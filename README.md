# Serprima Online Shop (Siap Deploy di Dokploy via Nixpacks)

Aplikasi toko online Serprima Store yang siap dideploy menggunakan **Nixpacks** di **Dokploy** dengan koneksi langsung ke layanan **PostgreSQL Dokploy**.

## File Utama
- **[Serprimastore.html](Serprimastore.html)** — Frontend toko online lengkap (katalog, varian, keranjang, checkout GPS & QRIS/Transfer, live tracking, panel admin tersembunyi via kode pencarian `andredc@1211991`).
- **[package.json](package.json)** — Konfigurasi Node.js (`>=20.0.0`) dan skrip `npm start` untuk Nixpacks.
- **[server.js](server.js)** — Server Express yang menyajikan `Serprimastore.html`, menyediakan endpoint `/rest/v1/*` kompatibel `@supabase/supabase-js` langsung ke PostgreSQL, serta otomatis menginisialisasi database jika tabel belum ada.
- **[.env.example](.env.example)** — Contoh variabel lingkungan untuk Dokploy.
- **[database/](database/README.md)** — Skema lengkap PostgreSQL, seed data, dan file gabungan `database/init_dokploy_full.sql`.

## Cara Deploy di Dokploy (Nixpacks)
1. Buat layanan **PostgreSQL** di Dokploy (atau pakai PostgreSQL Dokploy yang sudah ada).
2. Buat layanan **Application** dari repositori ini dengan **Build Type: Nixpacks**.
3. Tambahkan **Environment Variables** di Dokploy:
   ```env
   DATABASE_URL=postgresql://USER:PASSWORD@HOST_INTERNAL_DOKPLOY:5432/NAMA_DB
   AUTO_INIT_DB=true
   ```
   *(Tambahkan `DATABASE_SSL=true` jika database mewajibkan SSL).*
4. Klik **Deploy**.
   - Nixpacks otomatis menjalankan `npm ci` dan `npm start` (`node server.js`).
   - Endpoint healthcheck tersedia di `/health`.
