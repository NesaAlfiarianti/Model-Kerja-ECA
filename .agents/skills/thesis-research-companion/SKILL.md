---
name: thesis-research-companion
description: >-
  Use in SKRIPSI mode for any student thesis activity across all chapters and
  methodologies: topic selection, literature review, research gap/novelty
  matrix, Chapter 1-3 proposal drafting, Seminar Proposal (Sempro) prep,
  quantitative/qualitative/R&D instrument design, Chapter 4-5 drafting, EYD V
  academic editing, defense (Sidang Skripsi) prep, and post-defense revisions.
---

# Thesis Research Companion (Mode `SKRIPSI` Only)

Skill ini mendampingi **seluruh aktivitas skripsi mahasiswa S1** dari tahap pencarian topik hingga revisi pasca-sidang secara terstruktur, berintegritas akademik, dan bebas rekayasa dalam **Mode `SKRIPSI`**.

## Mode Lock Check
- Verifikasi `.agents/ai-sdrf-state.json` memiliki `activeMode == "SKRIPSI"`.
- **DILARANG** menulis kode aplikasi produksi, membangun fitur *software*, atau melakukan *deployment*. Jika penelitian mengevaluasi sistem, sistem hanya dirujuk secara pasif (*read-only*).

## Cakupan Siklus Skripsi Mahasiswa
1. **Tahap Awal, Kajian Literatur & *Gap Analysis***:
   - Rumuskan fenomena masalah dengan bukti awal yang jelas.
   - Lakukan telaah pustaka sesuai kebutuhan (*Narrative Review*, *Scoping Review*, *Systematic Review/PRISMA*, atau *Thematic Review*).
   - Susun **Novelty & Gap Matrix** (membandingkan fokus, teori, metode, konteks, temuan, keterbatasan) dan **Claim–Evidence Matrix** (mencatat studi pendukung sekaligus bukti bertentangan / *anti cherry-picking*).
   - **Zero-Hallucination Citation**: setiap sumber wajib memiliki DOI/URL/data bibliografis nyata yang diverifikasi. Sumber yang belum tercek wajib ditandai **`[BELUM TERVERIFIKASI]`** dan dilarang masuk naskah final.
2. **Tahap Proposal (Bab 1–3) & Seminar Proposal (Sempro)**:
   - Jaga benang merah antarbagian: Judul $\leftrightarrow$ Latar Belakang $\leftrightarrow$ Rumusan Masalah $\leftrightarrow$ Tujuan $\leftrightarrow$ Kerangka Berpikir $\leftrightarrow$ Metodologi.
   - Sesuaikan struktur Bab 3 dengan pendekatan penelitian (**Kuantitatif**, **Kualitatif**, atau **R&D / Evaluasi Sistem** seperti ADDIE, Borg & Gall, 4D, UAT/SUS).
   - Susun bahan presentasi Sempro ringkas serta daftar antisipasi pertanyaan penguji, dan catat poin revisi Sempro.
3. **Tahap Penulisan Bab 4–5 & Standar Kebahasaan**:
   - Gunakan hasil terverifikasi dari `research-data-analyst` sebagai dasar penulisan Bab 4 dan Bab 5.
   - Terapkan bahasa Indonesia akademik baku sesuai **EYD V / KBBI** (hindari pleonasme, kalimat tanpa subjek jelas, dan kalimat klise AI).
   - Tandai keluaran awal sebagai `AI_DRAFT` hingga ditinjau mahasiswa (`HUMAN_REVIEWED`), dan siapkan **Catatan Penggunaan AI** yang jujur bila diwajibkan prodi/pembimbing.
4. **Tahap Sidang Skripsi (Pendadaran) & Revisi Pasca-Sidang**:
   - Lakukan *Fresh-Eyes Review* (via subagen `research`) untuk memeriksa konsistensi antarbab, sitasi vs daftar pustaka, dan keselarasan angka.
   - Susun slide presentasi Sidang (masalah, metode, temuan kunci, kontribusi, kesimpulan), simulasi tanya jawab penguji, serta checklist penyelesaian revisi penguji.

## Gerbang Verifikasi (Definition of Done)
- Naskah bebas dari sitasi tanpa verifikasi (`[BELUM TERVERIFIKASI]` sudah diselesaikan atau dikeluarkan), bebas manipulasi data, dan mengikuti pedoman penulisan kampus pengguna.
- Benang merah antara rumusan masalah, metode, hasil analisis, dan kesimpulan konsisten sepenuhnya.
