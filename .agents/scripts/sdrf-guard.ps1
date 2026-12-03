$ErrorActionPreference = 'Stop'

function Write-JsonOut($obj) {
    $obj | ConvertTo-Json -Depth 8 -Compress
}

try {
    $rawInput = [Console]::In.ReadToEnd()
    if ([string]::IsNullOrWhiteSpace($rawInput)) {
        Write-JsonOut @{}
        exit 0
    }

    $payload = $rawInput | ConvertFrom-Json
    $eventName = $payload.hookEventName
    $statePath = Join-Path (Split-Path -Parent $PSScriptRoot) 'ai-sdrf-state.json'

    if (-not (Test-Path $statePath)) {
        Write-JsonOut @{}
        exit 0
    }

    $state = Get-Content -Path $statePath -Raw -Encoding UTF8 | ConvertFrom-Json
    $activeMode = if ($state.activeMode) { [string]$state.activeMode } else { 'UNSET' }
    $goals = @($state.goals)
    $inProgress = @($goals | Where-Object { $_.status -eq 'in_progress' })

    if ($eventName -eq 'PreInvocation') {
        $invNum = if ($null -ne $payload.invocationNum) { [int]$payload.invocationNum } else { 1 }
        if ($invNum -gt 1) {
            Write-JsonOut @{}
            exit 0
        }

        $goalSummary = if ($inProgress.Count -gt 0) {
            ($inProgress | ForEach-Object { "$($_.id): $($_.title)" }) -join '; '
        } elseif ($goals.Count -gt 0) {
            $pending = @($goals | Where-Object { $_.status -eq 'pending' })
            if ($pending.Count -gt 0) {
                "Pending: " + (($pending | ForEach-Object { "$($_.id): $($_.title)" }) -join '; ')
            } else {
                "Semua goal saat ini selesai; tetapkan goal baru jika ada target lanjutan."
            }
        } else {
            "Belum ada goal terdaftar di PROJECT_GOALS.md."
        }

        $msg = switch ($activeMode) {
            'DEV' {
                "[AI-SDRF v2.0 MODE LOCK: DEV] Fokus 100% perancangan & pengembangan perangkat lunak (stack-agnostic). Dilarang aktivitas skripsi/literatur. Target aktif -> $goalSummary"
            }
            'SKRIPSI' {
                "[AI-SDRF v2.0 MODE LOCK: SKRIPSI] Fokus 100% penelitian & aktivitas skripsi mahasiswa. Dilarang coding/modifikasi aplikasi produksi. Target aktif -> $goalSummary"
            }
            default {
                "[AI-SDRF v2.0 MODE GATE] activeMode masih UNSET. Konfirmasikan mode (DEV atau SKRIPSI) beserta Pursuit Goal sebelum mulai bekerja."
            }
        }

        Write-JsonOut @{
            injectSteps = @(
                @{
                    systemMessage = @{
                        systemMessage = $msg
                    }
                }
            )
        }
        exit 0
    }

    if ($eventName -eq 'PreToolUse') {
        $strictOn = ($null -eq $state.strictToolGuardEnabled) -or ([bool]$state.strictToolGuardEnabled)
        if (-not $strictOn) {
            Write-JsonOut @{ decision = 'allow' }
            exit 0
        }

        $toolName = [string]$payload.toolCall.name
        $args = $payload.toolCall.args

        if ($toolName -eq 'run_command') {
            $cmd = [string]$args.CommandLine
            if ($cmd -match '(?i)(git\s+push\s+.*(--force|-f\b)|git\s+reset\s+--hard|\bDROP\s+(DATABASE|TABLE|SCHEMA)\b|\bTRUNCATE\s+TABLE\b)') {
                Write-JsonOut @{
                    decision = 'force_ask'
                    reason   = '[AI-SDRF HARD BOUNDARY] Perintah berisiko/destruktif terdeteksi. Wajib persetujuan eksplisit pengguna sebelum dijalankan.'
                }
                exit 0
            }
            Write-JsonOut @{ decision = 'allow' }
            exit 0
        }

        if ($toolName -in @('write_file', 'edit_file')) {
            $targetPath = [string]$args.Path
            $normPath = $targetPath -replace '\\', '/'
            $leaf = Split-Path -Leaf $targetPath

            # Always protect secrets / private keys unless explicitly approved by user
            if ($leaf -match '^(credentials\.json|id_rsa.*|.*\.pem|.*\.key|\.env(\..*)?)$' -and $leaf -notmatch '^\.env\.(example|sample|template|dist)$') {
                Write-JsonOut @{
                    decision = 'force_ask'
                    reason   = "[AI-SDRF ZERO-LEAKAGE GUARD] Penulisan/modifikasi berkas sensitif ($leaf) wajib disetujui eksplisit oleh pengguna."
                }
                exit 0
            }

            # Allow updating mode & goal state files even while UNSET
            $isStateFile = ($normPath -match '(^|/)(\.agents/ai-sdrf-state\.json|PROJECT_GOALS\.md)$')
            if ($activeMode -eq 'UNSET' -and (-not $isStateFile)) {
                Write-JsonOut @{
                    decision = 'deny'
                    reason   = '[AI-SDRF MODE GATE] activeMode masih UNSET. Tetapkan mode DEV atau SKRIPSI pada .agents/ai-sdrf-state.json dan PROJECT_GOALS.md sebelum membuat/mengubah berkas proyek.'
                }
                exit 0
            }

            if ($activeMode -eq 'SKRIPSI') {
                $isAnalysisFolder = ($normPath -match '(^|/)(analisis|research_scripts|olah_data|figures)/')
                if ((-not $isAnalysisFolder) -and ($leaf -match '\.(php|js|ts|jsx|tsx|vue|svelte|css|scss|html|sql|dart|kt|swift|java|cs|go|rs|c|cpp|h)$')) {
                    Write-JsonOut @{
                        decision = 'deny'
                        reason   = "[AI-SDRF MODE LOCK: SKRIPSI] Dilarang membuat/mengubah kode aplikasi ($leaf) saat Mode SKRIPSI aktif. Lakukan Mode Handover eksplisit ke Mode DEV jika ingin mengerjakan perangkat lunak."
                    }
                    exit 0
                }
            }

            if ($activeMode -eq 'DEV') {
                if ($normPath -match '(?i)(^|/)(.*(skripsi|bab[ _-]?[1-5]|sempro|proposal_skripsi|kuesioner|daftar_pustaka|sidang).*)\.(md|docx|txt|tex)$') {
                    Write-JsonOut @{
                        decision = 'deny'
                        reason   = "[AI-SDRF MODE LOCK: DEV] Dilarang menyusun dokumen skripsi/instrumen penelitian ($leaf) saat Mode DEV aktif. Lakukan Mode Handover eksplisit ke Mode SKRIPSI."
                    }
                    exit 0
                }
            }
        }

        Write-JsonOut @{ decision = 'allow' }
        exit 0
    }

    if ($eventName -eq 'Stop') {
        $guardOn = ($null -eq $state.pursuitGuardEnabled) -or ([bool]$state.pursuitGuardEnabled)
        $isNormalEnd = ($payload.terminationReason -eq 'NO_TOOL_CALL')
        $alreadyContinued = [bool]$payload.continuationActive

        if ($guardOn -and $isNormalEnd -and (-not $alreadyContinued) -and ($activeMode -ne 'UNSET') -and ($inProgress.Count -gt 0)) {
            $ids = ($inProgress | ForEach-Object { $_.id }) -join ', '
            Write-JsonOut @{
                decision = 'continue'
                reason   = "[AI-SDRF PURSUIT GUARD] Goal aktif ($ids) pada Mode $activeMode masih berstatus 'in_progress'. Verifikasi pemenuhan Definition of Done dengan bukti nyata lalu perbarui status ke 'done' di .agents/ai-sdrf-state.json dan PROJECT_GOALS.md (atau tandai 'blocked'/'paused' jika menunggu input pengguna)."
            }
            exit 0
        }

        Write-JsonOut @{}
        exit 0
    }

    Write-JsonOut @{}
} catch {
    Write-Output '{}'
    exit 0
}
