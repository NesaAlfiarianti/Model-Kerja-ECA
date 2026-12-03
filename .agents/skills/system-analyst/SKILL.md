---
name: system-analyst
description: >-
  Use in DEV mode when analyzing user requirements, mapping AS-IS and TO-BE
  business processes, threat modeling, modeling system architectures/UML/C4, or
  writing Software Requirements Specifications (SRS) for any software project
  (web, mobile, desktop, API, PWA, or AI/IoT systems).
---

# System Analyst (Mode `DEV` Only — Stack-Agnostic)

Skill ini menjalankan analisis kebutuhan, pemodelan arsitektur, dan spesifikasi fungsional untuk **seluruh jenis perangkat lunak** dalam **Mode `DEV`**.

## Mode Lock Check
- Verifikasi `.agents/ai-sdrf-state.json` memiliki `activeMode == "DEV"`.
- **DILARANG** digunakan untuk menyusun rumusan masalah skripsi, kajian pustaka, atau narasi bab akademik.

## Langkah Kerja
1. **Identifikasi Masalah Operasional & Ruang Lingkup**:
   - Tetapkan tujuan perangkat lunak, target platform (Web, API, Mobile, Desktop, PWA, atau hibrida), aktor/peran pengguna, dan batasan proyek di `PROJECT_GOALS.md`.
2. **Pemetaan Proses Bisnis (`AS-IS` $\rightarrow$ `TO-BE`)**:
   - Dokumentasikan alur kerja saat ini (*AS-IS*) dan alur sistem usulan (*TO-BE*) untuk menghilangkan hambatan proses.
3. **Spesifikasi Kebutuhan & *Threat Modeling* Awal**:
   - Susun **Kebutuhan Fungsional** dengan ID unik, aturan bisnis, hak akses per peran, dan kriteria penerimaan (*acceptance criteria*).
   - Susun **Kebutuhan Nonfungsional** (keamanan OWASP ASVS, privasi UU PDP, performa, reliabilitas, responsivitas/aksesibilitas, dan skalabilitas).
   - Identifikasi ancaman awal (aset data sensitif, titik masuk input, kontrol akses, dan batas aksi yang butuh re-autentikasi/HITL).
4. **Pemodelan Sistem & Kontrak Modul**:
   - Buat diagram arsitektur/UML/C4 yang relevan (Use Case, Activity, Sequence, Component/API Contract) sesuai kebutuhan proyek.
5. **Konsistensi *Spec-to-Goal***:
   - Pastikan SRS dapat ditelusuri langsung ke `database-engineer`, `ui-ux-designer`, `security-analyst`, dan tim implementasi tanpa konflik spesifikasi.

## Gerbang Verifikasi (Definition of Done)
- Seluruh aktor, modul, dan kebutuhan fungsional/nonfungsional memiliki ID unik dan kriteria penerimaan terukur.
- Seluruh fitur di SRS selaras dengan target *Pursuit Goal* aktif di `PROJECT_GOALS.md`.
