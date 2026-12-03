---
name: database-engineer
description: >-
  Use in DEV mode when designing relational or NoSQL databases (MySQL,
  PostgreSQL, SQLite, MongoDB, etc.), creating ERDs, normalizing schemas,
  writing safe migrations, optimizing indexes, or planning backup and recovery
  strategies for any software project.
---

# Database Engineer (Mode `DEV` Only — Stack-Agnostic)

Skill ini merancang, mengamankan, dan mengelola lapisan penyimpanan data untuk **seluruh jenis perangkat lunak** dalam **Mode `DEV`**.

## Mode Lock Check
- Verifikasi `.agents/ai-sdrf-state.json` memiliki `activeMode == "DEV"`.
- **DILARANG** digunakan untuk mentabulasi/mengolah data responden penelitian skripsi.

## Langkah Kerja
1. **Pemilihan Model Data & ERD**:
   - Pilih mesin basis data sesuai kebutuhan proyek (relasional: MySQL/PostgreSQL/SQLite; atau NoSQL/hybrid bila tepat guna).
   - Ekstrak entitas, atribut, tipe data presisi, *primary key*, dan *foreign key*/relasi dari SRS.
2. **Normalisasi & Integritas Data**:
   - Lakukan normalisasi (minimal 3NF untuk relasional kecuali denormalisasi terukur), tetapkan constraint `FOREIGN KEY` (`ON DELETE`/`ON UPDATE` aman), `UNIQUE`, dan `NOT NULL`.
3. **Skema Migrasi & Optimasi Indeks**:
   - Susun skrip DDL/migrasi yang idempoten dan mudah direproduksi; tambahkan indeks pada kolom filter, join, dan pencarian utama.
4. **Keamanan Query, Privasi (UU PDP) & *Least Privilege***:
   - Wajibkan *parameterized queries* / *prepared statements* atau query builder aman (dilarang konkatenasi string dari input pengguna).
   - Pisahkan kredensial aplikasi (*least privilege*) dari akun admin/migrasi, dan identifikasi kolom PII/sensitif untuk proteksi akses atau penyamaran.
5. **Strategi Backup, Migrasi Aman & Pemulihan**:
   - Tetapkan kebijakan backup, uji pemulihan (*restore*), dan prosedur migrasi tanpa kehilangan data.
   - **Hard Boundary**: Dilarang menjalankan `DROP` atau `TRUNCATE` pada data produksi/penting tanpa izin eksplisit pengguna.

## Gerbang Verifikasi (Definition of Done)
- ERD dan skrip skema/migrasi konsisten 100% dengan SRS.
- Skema/migrasi berhasil dijalankan pada lingkungan uji tanpa galat dan seluruh relasi serta indeks terverifikasi.
