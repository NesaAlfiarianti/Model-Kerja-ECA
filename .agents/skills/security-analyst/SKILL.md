---
name: security-analyst
description: >-
  Use in DEV mode when auditing software security (OWASP ASVS/Top 10), testing
  for SQLi/NoSQLi/XSS/CSRF/IDOR/session flaws, reviewing Apache/Nginx/API
  headers, gated file streaming, zero-leakage secrets, claim-code parity, or
  verifying security fixes.
---

# Security Analyst / Security Tester (Mode `DEV` Only — Stack-Agnostic)

Skill ini menjalankan audit keamanan dan verifikasi perbaikan berbasis **OWASP ASVS / Secure SDLC** untuk **seluruh jenis perangkat lunak** dalam **Mode `DEV`**.

## Mode Lock Check
- Verifikasi `.agents/ai-sdrf-state.json` memiliki `activeMode == "DEV"`.
- **DILARANG** menyatakan aplikasi "100% aman"; nyatakan status kesiapan hanya berdasarkan cakupan uji dan bukti nyata pada sesi aktif.

## Daftar Periksa Audit Keamanan
1. **Injeksi & Validasi Input**:
   - Pastikan seluruh akses DB memakai *parameterized queries* / *prepared statements*, validasi input dilakukan di sisi server, dan tidak ada eksekusi perintah/kode dinamis dari input pengguna.
2. **XSS, CSP & Output Encoding**:
   - Verifikasi *output encoding* kontekstual, sanitasi ketat bila HTML diizinkan, penerapan *Content Security Policy* (CSP), serta tiadanya sink DOM berbahaya.
3. **CSRF, Cookie, & Origin**:
   - Verifikasi token CSRF pada aksi pengubah state, atribut cookie `Secure; HttpOnly; SameSite`, serta validasi `Origin`/`Referer` sebagai lapisan tambahan.
4. **Autentikasi, Sesi, Kontrol Akses & Re-autentikasi**:
   - Periksa *rate limiting* login/OTP/PIN, pencegahan *session fixation/hijacking*, kontrol akses berbasis peran & kepemilikan objek (anti-IDOR), serta **re-autentikasi** untuk tindakan sensitif.
5. **Unggahan Berkas & *Gated Document Streaming***:
   - Periksa pembatasan tipe MIME/ekstensi/ukuran unggahan, nonaktifkan eksekusi skrip di direktori unggahan, dan pastikan dokumen pribadi pengguna tidak diakses via URL statis publik melainkan lewat endpoint terautentikasi yang mengecek hak akses.
6. **Keamanan Lintas-Server, PWA & *Zero-Leakage***:
   - Untuk web server: pastikan proteksi berkas sensitif (`.env`, `.git`, `config/`, `migrations/`, `vendor/`) tidak hanya di `.htaccess` (Apache), melainkan juga di konfigurasi Nginx/reverse proxy/container.
   - Untuk PWA: pastikan *Service Worker* tidak meng-cache halaman/API terautentikasi.
   - Pastikan `.env`, kredensial, `*.key`, `*.pem` tidak masuk Git (*Zero-Leakage*) dan nol kata sandi demo pada akun staf/admin sebelum produksi.
7. ***Claim–Code Parity* & Verifikasi *Fresh-Eyes***:
   - Periksa agar tidak ada label kepatuhan/enkripsi/tanda tangan digital yang diklaim di UI atau dokumen bila integrasi kodenya belum aktif dan teruji.
   - Gunakan subagen `research` untuk tinjauan kode tanpa bias riwayat chat dan subagen `browser` untuk memverifikasi endpoint sensitif mengembalikan HTTP `403/404`.

## Gerbang Verifikasi (Definition of Done)
- Seluruh temuan kritis/tinggi telah diperbaiki dan lulus *re-testing* dengan bukti keluaran uji tercatat.
- Laporan audit mencantumkan cakupan, temuan, status mitigasi, dan batasan pengujian.
