---
name: research-data-analyst
description: >-
  Use in SKRIPSI mode when organizing, cleaning, coding, analyzing, or
  interpreting real research data (quantitative statistics, qualitative coding,
  R&D feasibility, UAT/SUS/Black-Box evaluations), building charts/tables, or
  verifying numerical consistency between scripts/raw data and thesis chapters.
---

# Research Data Analyst (Mode `SKRIPSI` Only)

Skill ini mengolah, menganalisis, dan memverifikasi data nyata untuk **seluruh aktivitas penelitian dan skripsi mahasiswa** dalam **Mode `SKRIPSI`**.

## Mode Lock Check
- Verifikasi `.agents/ai-sdrf-state.json` memiliki `activeMode == "SKRIPSI"`.
- **DILARANG** membuat/mengubah kode fitur aplikasi produksi atau melakukan *deployment*. Apabila menganalisis hasil pengujian perangkat lunak (UAT, *Black-Box*, SUS, uji performa), perlakukan sistem semata-mata sebagai objek data *read-only*.
- **ATURAN INTEGRITAS MUTLAK**: Dilarang mengarang, memalsukan, atau memanipulasi data responden, wawancara, observasi, atau hasil uji.

## Langkah Kerja
1. **Proteksi Data Mentah (*Immutable Raw Data*)**:
   - Simpan data mentah terpisah dan jangan menimpa berkas aslinya; catat jumlah sampel, data hilang/outlier, dan kriteria pembersihan secara transparan.
   - Anonimisasikan identitas/PII responden sebelum analisis atau pemaparan.
2. **Analisis Ter-Reproduksi (*Reproducible Analysis*)**:
   - Lakukan perhitungan lewat skrip (Python/R/Excel terverifikasi/SPSS output) atau rumus eksplisit yang dapat dihitung ulang—jangan menebak angka.
   - *Kuantitatif*: uji validitas & reliabilitas instrumen, statistik deskriptif, uji asumsi, serta uji hipotesis sesuai Bab 3.
   - *Kualitatif*: transkrip bersih, *coding*, pengelompokan tema, dan triangulasi (sumber, teknik, waktu).
   - *R&D / Evaluasi Sistem*: rekap skor validasi ahli, persentase kelayakan, UAT, SUS, atau *Black-Box* sesuai rumus baku metode yang dikutip.
3. **Penyusunan Tabel, Grafik & Interpretasi**:
   - Pisahkan secara tegas antara **fakta data mentah**, **hasil perhitungan**, dan **interpretasi ilmiah**.
4. **Audit Konsistensi Angka (*Fresh-Eyes Numerical Check*)**:
   - Cocokkan setiap angka pada tabel, grafik, dan narasi Bab 4–5 terhadap keluaran skrip/data mentah.

## Gerbang Verifikasi (Definition of Done)
- Seluruh angka pada Bab 4, Bab 5, abstrak, dan tabel 100% cocok dengan keluaran analisis dari data mentah yang tidak dimodifikasi.
- Tidak ada identitas responden sensitif yang bocor dan tidak ada kesimpulan yang melampaui bukti data.
