# PROJECT GOALS & MODE TRACKER (AI-SDRF v2.0)

Berkas ini adalah papan kendali **Pursuit Goals** dan **Mode Aktif** proyek.  
Status mesin disinkronkan dengan [ai-sdrf-state.json](file:///d:/MODEL%20KERJA/.agents/ai-sdrf-state.json) dan ditegakkan oleh [AGENTS.md](file:///d:/MODEL%20KERJA/AGENTS.md) serta [sdrf-guard.ps1](file:///d:/MODEL%20KERJA/.agents/scripts/sdrf-guard.ps1).

---

## Status Mode Saat Ini
- **Mode Aktif**: `UNSET` *(Wajib pilih `DEV` atau `SKRIPSI` sebelum modifikasi berkas kerja)*
- **Strict Tool Guard (`PreToolUse`)**: Aktif (`strictToolGuardEnabled: true`)
- **Pursuit Guard (`Stop`)**: Aktif (`pursuitGuardEnabled: true`)

---

## Daftar *Pursuit Goals*

| ID | Mode | Goal / Target Akhir | Kriteria Selesai (*Definition of Done*) | Status | Bukti Verifikasi |
| :---: | :---: | :--- | :--- | :---: | :--- |
| `G1` | *(DEV / SKRIPSI)* | *Tetapkan goal pertama proyek* | *Kriteria selesai terukur & dapat diverifikasi* | `pending` | *Belum ada* |

---

## Panduan Penggunaan Cepat

### 1. Untuk Seluruh Perancangan / Pembangunan Software (`DEV`)
Contoh aktivasi:
> *"Aktifkan Mode DEV. Tetapkan Goal G1: Susun SRS, arsitektur sistem, dan skema database untuk aplikasi [Web/Mobile/API/Desktop] sesuai kebutuhan proyek."*

Untuk menuntaskan target besar end-to-end:
> `/goal Aktifkan Mode DEV dan selesaikan Goal G1 sampai lolos verifikasi.`

### 2. Untuk Seluruh Aktivitas Skripsi Mahasiswa (`SKRIPSI`)
Contoh aktivasi (bisa untuk Sempro, Metodologi Kuantitatif/Kualitatif/R&D, Olah Data, Bab 4–5, maupun Persiapan Sidang):
> *"Aktifkan Mode SKRIPSI. Tetapkan Goal G1: Susun matriks gap penelitian dari literatur terverifikasi dan draf Bab 1–3 untuk Seminar Proposal."*

Untuk menuntaskan target besar end-to-end:
> `/goal Aktifkan Mode SKRIPSI dan selesaikan Goal G1 sesuai standar akademik.`

### 3. Berpindah Mode Secara Terkontrol (*Mode Handover*)
> *"Checkpoint Mode DEV, lalu lakukan Mode Handover ke Mode SKRIPSI dengan Goal G2: Analisis data UAT dan penulisan Bab 4."*
