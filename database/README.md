# Database PostgreSQL Serprima Store (Siap Dokploy)

Folder ini berisi skema database PostgreSQL lengkap yang disesuaikan 100% dengan sistem olshop pada [Serprimastore.html](file:///D:/JOB%20SISTEM/Serprima%20Store/Serprimastore.html) serta tetap kompatibel penuh dengan data awal di [products_rows.sql](file:///D:/JOB%20SISTEM/Serprima%20Store/products_rows.sql).

## Daftar File

- **[init_dokploy_full.sql](file:///D:/JOB%20SISTEM/Serprima%20Store/database/init_dokploy_full.sql)** — File gabungan (`01_schema.sql` + `02_seed_data.sql`) dalam satu transaksi `BEGIN ... COMMIT`. **Paling praktis untuk langsung dijalankan di PostgreSQL Dokploy.**
- **[01_schema.sql](file:///D:/JOB%20SISTEM/Serprima%20Store/database/01_schema.sql)** — DDL lengkap (tabel, index, trigger sinkronisasi otomatis, fungsi login admin, dan view laporan).
- **[02_seed_data.sql](file:///D:/JOB%20SISTEM/Serprima%20Store/database/02_seed_data.sql)** — Data awal (`shop_settings`, 15 produk dari `products_rows.sql`, contoh order `#SERP-1001`, dan akun admin/master ter-hash `bcrypt`).
- **[03_postgrest_roles.sql](file:///D:/JOB%20SISTEM/Serprima%20Store/database/03_postgrest_roles.sql)** — Setup role opsional jika menggunakan PostgREST terpisah di Dokploy.
- **[docker-compose.dokploy.yml](file:///D:/JOB%20SISTEM/Serprima%20Store/database/docker-compose.dokploy.yml)** — Template Docker Compose Dokploy (PostgreSQL + PostgREST + Nginx `/rest/v1/`) jika ingin menghubungkan `Serprimastore.html` langsung tanpa Supabase Cloud.

---

## Ringkasan Struktur Tabel

1. **`public.shop_settings`**
   - Row singleton (`id = 1`) dengan kolom `settings_data (jsonb)` yang menyimpan seluruh konfigurasi toko dari panel Admin HTML: `brandName`, `brandLogoUrl`, `themeColor`, `imageCompression`, `copyrightText`, `systemCraftedText`, `socialWa`/`Fb`/`Ig`/`Yt`/`Tiktok`/`Web`/`Email`/`Phone`/`Map`/`Gdrive`, `currency`, `exchangeRate`, `categories`, `paymentMethods` (termasuk `qrCode`), `expeditions`, dan `bannerData`.
2. **`public.products`**
   - Menyatukan kolom yang dipakai `Serprimastore.html` (`title`, `price`, `original_price`, `category`, `image`, `images`, `description`, `variants_data`, `variants`, `rating`, `sold`, `created_at`) sekaligus kolom `products_rows.sql` (`image_url`, `stock`, `currency`, `promo_label`).
   - Dilengkapi trigger **`sync_product_fields()`** yang otomatis:
     - Menyinkronkan `image`, `images`, dan `image_url` (termasuk format `["url"]` maupun `{"urls": ["url"]}`).
     - Menyinkronkan `variants_data` (`jsonb`) dan `variants` (`text`), serta membersihkan string `'[]'` agar tidak terbaca sebagai nama varian di modal produk.
     - Menyinkronkan tag `[BADGE:...]` dan `[STOCK:...]` di `description` dengan kolom `custom_badge`, `promo_label`, dan `stock`.
3. **`public.orders`**
   - Menyimpan checkout lengkap dari HTML: `order_code` (`#SERP-XXXX`), `buyer_name`, `buyer_address`, `gps_location`, `buyer_lat`, `buyer_lng`, `payment_method`, `payment_proof`, `expedition`, `items (jsonb)`, `total_price`, `order_currency`, `status`, `created_at`.
   - Dilengkapi trigger **`sync_order_fields()`** yang mengekstrak foto bukti bayar dari format `payment_method || PROOF:<base64>` ke kolom `payment_proof` tanpa merusak kompatibilitas frontend HTML.
4. **`public.order_items`**
   - Tabel relasional detail item per pesanan (`order_id`, `product_id`, `product_title`, `variant_name`, `unit_price`, `quantity`, `subtotal`) yang **terisi otomatis** oleh trigger setiap kali `orders.items` di-insert/update.
5. **`public.order_status_history`**
   - Mencatat riwayat perubahan status pesanan (`Diproses` → `Dikirim` → `Selesai`) secara otomatis untuk keperluan audit & live tracking.
6. **`public.admin_users`**
   - Menyimpan kredensial admin (`andredc` / `andredc2026`) dan master (`andre de carvalho` / `@02121991`) dengan hashing `bcrypt` (`pgcrypto`), plus fungsi SQL `verify_admin_login()` dan `reset_admin_credentials()`.
7. **Views Laporan**:
   - `public.v_products_active`
   - `public.v_orders_clean`
   - `public.v_sales_summary`

---

## Cara Menjalankan di PostgreSQL Dokploy

### Opsi A: Database PostgreSQL Dokploy yang Sudah Ada
1. Buka dashboard **Dokploy** → pilih service **PostgreSQL** Anda.
2. Masuk melalui **Terminal** container PostgreSQL (atau hubungkan via DBeaver / pgAdmin / Adminer menggunakan Internal/External Host & Port Dokploy).
3. Jalankan file `init_dokploy_full.sql`:
   ```bash
   psql -U <DB_USER> -d <DB_NAME> -f init_dokploy_full.sql
   ```
   Atau salin seluruh isi [init_dokploy_full.sql](file:///D:/JOB%20SISTEM/Serprima%20Store/database/init_dokploy_full.sql) dan jalankan di SQL Query Editor (pgAdmin / DBeaver / Adminer).

### Opsi B: Deploy Lengkap di Dokploy agar `Serprimastore.html` Langsung Terhubung
Karena `Serprimastore.html` berjalan di browser menggunakan `@supabase/supabase-js` (HTTP REST API), browser tidak bisa langsung terhubung ke port PostgreSQL `5432`.
1. Deploy [docker-compose.dokploy.yml](file:///D:/JOB%20SISTEM/Serprima%20Store/database/docker-compose.dokploy.yml) sebagai **Compose Service** di Dokploy (jangan lupa ubah `POSTGRES_PASSWORD` dan `PGRST_JWT_SECRET` pada Environment Variables Dokploy).
2. Arahkan domain Dokploy Anda ke port `80` service `api-gateway` (misal `https://api.tokoanda.com`).
3. Pada [Serprimastore.html](file:///D:/JOB%20SISTEM/Serprima%20Store/Serprimastore.html) baris 1215–1216, ganti:
   ```js
   const supabaseUrl = 'https://api.tokoanda.com';
   const supabaseKey = 'dokploy-anon-key';
   ```
   *(Catatan: `docker-compose.dokploy.yml` memakai role `serprima_admin` sebagai anonymous role untuk contoh cepat; untuk produksi publik, disarankan memakai role `web_anon` terbatas melalui `03_postgrest_roles.sql` serta membatasi akses tulis admin dengan JWT/backend).*
