<#
.SYNOPSIS
    Memasang AI-SDRF v2.0 sebagai standar global di ~/.gemini/config/ agar seluruh
    proyek (software development maupun skripsi mahasiswa) di mesin ini mengikuti
    model kerja AI-SDRF. Jalankan skrip ini secara eksplisit oleh pemilik mesin.
#>
param(
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$globalConfig = Join-Path $env:USERPROFILE '.gemini\config'

Write-Host "Sumber AI-SDRF : $projectRoot"
Write-Host "Target Global  : $globalConfig"

if (-not (Test-Path $globalConfig)) {
    if ($WhatIf) {
        Write-Host "[WhatIf] Akan membuat direktori: $globalConfig"
    } else {
        New-Item -ItemType Directory -Path $globalConfig -Force | Out-Null
    }
}

$skillsSrc = Join-Path $projectRoot '.agents\skills'
$skillsDst = Join-Path $globalConfig 'skills'

if ($WhatIf) {
    Write-Host "[WhatIf] Akan menyalin AGENTS.md -> $(Join-Path $globalConfig 'AGENTS.md')"
    Write-Host "[WhatIf] Akan menyalin skills -> $skillsDst"
    Write-Host "[WhatIf] Catatan: Untuk proyek baru, salin juga .agents/hooks.json, .agents/scripts/sdrf-guard.ps1, .agents/ai-sdrf-state.json, dan PROJECT_GOALS.md ke root proyek."
} else {
    Copy-Item -Path (Join-Path $projectRoot 'AGENTS.md') -Destination (Join-Path $globalConfig 'AGENTS.md') -Force
    if (-not (Test-Path $skillsDst)) { New-Item -ItemType Directory -Path $skillsDst -Force | Out-Null }
    Copy-Item -Path (Join-Path $skillsSrc '*') -Destination $skillsDst -Recurse -Force
    Write-Host "Berhasil memasang AGENTS.md dan 6 skill AI-SDRF v2.0 ke konfigurasi global ($globalConfig)."
    Write-Host "Catatan: Untuk penegakan hook per proyek, salin folder .agents/ dan PROJECT_GOALS.md ke setiap root repo proyek baru."
}
