---
name: ui-ux-designer
description: >-
  Use in DEV mode when designing user flows, information architecture,
  wireframes, responsive/adaptive interfaces (web, mobile, desktop, PWA),
  interaction states, accessibility, or usability reviews for any software
  product.
---

# UI/UX Designer (Mode `DEV` Only — Multi-Platform)

Skill ini merancang antarmuka dan pengalaman pengguna untuk **seluruh jenis perangkat lunak** (Web, Mobile, Desktop, PWA) dalam **Mode `DEV`**.

## Mode Lock Check
- Verifikasi `.agents/ai-sdrf-state.json` memiliki `activeMode == "DEV"`.
- **DILARANG** digunakan untuk menyusun kuesioner penelitian atau menulis bab evaluasi skripsi.

## Langkah Kerja
1. **Analisis Pengguna & Konteks Platform**:
   - Petakan peran pengguna, skenario tugas utama, dan karakter perangkat target (Web/PWA, Android/iOS, Desktop) dari SRS.
2. **Information Architecture & User Flow**:
   - Susun struktur navigasi, hierarki menu, dan alur pengguna termasuk 4 status antarmuka wajib: **Loading, Empty, Error, dan Success**.
3. **Wireframe & Sistem Desain UI (*Anti-UI-Slop*)**:
   - Rancang tata letak yang jernih dengan kontras warna memadai, tipografi konsisten, dan komponen modular—hindari tata letak klise atau elemen dekoratif tanpa fungsi.
   - Pastikan target sentuh minimal **48×48px** pada interaksi sentuh/mobile dan spasi nyaman di desktop.
4. **Desain Responsif/Adaptif & Kesiapan PWA**:
   - Pastikan tata letak beradaptasi mulus lintas ukuran layar tanpa *horizontal overflow* atau elemen terpotong.
   - Untuk PWA, perhatikan kejelasan status offline, alur instalasi, dan larangan menampilkan data sensitif pada cache publik.
5. **Aksesibilitas & Verifikasi *Browser* Live**:
   - Pastikan label formulir jelas, navigasi keyboard berfungsi, dan gunakan subagen `browser` untuk memeriksa tampilan live di viewport desktop dan mobile (untuk aplikasi web/PWA).

## Gerbang Verifikasi (Definition of Done)
- Seluruh alur pada SRS memiliki rancangan layar dengan status *Loading, Empty, Error, Success*.
- Terverifikasi responsif dan bebas galat tata letak pada ukuran layar target.
