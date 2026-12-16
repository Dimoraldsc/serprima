-- ============================================================================
-- SERPRIMA ONLINE SHOP - FULL POSTGRESQL INIT SCRIPT (DOKPLOY READY)
-- Gabungan 01_schema.sql + 02_seed_data.sql dalam satu transaksi atomik
-- ============================================================================
BEGIN;

-- ============================================================================
-- SERPRIMA ONLINE SHOP - POSTGRESQL DATABASE SCHEMA (DOKPLOY READY)
-- ============================================================================
-- Kompatibel dengan:
--   1. PostgreSQL 14 / 15 / 16 / 17+ di Dokploy (Standalone / Vanilla)
--   2. PostgREST / Supabase Self-Hosted di Dokploy (via Serprimastore.html)
--   3. Import data lama dari products_rows.sql maupun payload baru Serprimastore.html
-- ============================================================================

-- 1. Extensions
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 2. Generic updated_at trigger helper
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at := now();
    RETURN NEW;
END;
$$;

-- ============================================================================
-- TABLE: public.shop_settings
-- Menyimpan konfigurasi toko global (brand, logo, tema, kurs, kategori,
-- metode pembayaran + QR, ekspedisi, banner slider, sosial media, footer)
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.shop_settings (
    id integer PRIMARY KEY DEFAULT 1 CHECK (id = 1),
    settings_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    store_name text DEFAULT 'Serprima Unipessoal, Lda',
    ai_enabled boolean NOT NULL DEFAULT true,
    ai_provider text DEFAULT 'sumopod',
    ai_model text DEFAULT 'gpt-4o-mini',
    ai_api_key text DEFAULT '',
    ai_persona text DEFAULT 'Asisten Portal',
    ai_instructions text DEFAULT '',
    data jsonb DEFAULT '{}'::jsonb,
    settings jsonb DEFAULT '{}'::jsonb,
    ai_settings jsonb DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS store_name text DEFAULT 'Serprima Unipessoal, Lda';
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS ai_enabled boolean NOT NULL DEFAULT true;
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS ai_provider text DEFAULT 'sumopod';
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS ai_model text DEFAULT 'gpt-4o-mini';
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS ai_api_key text DEFAULT '';
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS ai_persona text DEFAULT 'Asisten Portal';
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS ai_instructions text DEFAULT '';
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS data jsonb DEFAULT '{}'::jsonb;
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS settings jsonb DEFAULT '{}'::jsonb;
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS ai_settings jsonb DEFAULT '{}'::jsonb;

DROP TRIGGER IF EXISTS trg_shop_settings_updated_at ON public.shop_settings;
CREATE TRIGGER trg_shop_settings_updated_at
    BEFORE UPDATE ON public.shop_settings
    FOR EACH ROW
    EXECUTE FUNCTION public.set_updated_at();

-- ============================================================================
-- TABLE: public.products
-- Mendukung penuh payload dari Serprimastore.html DAN format products_rows.sql
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.products (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    title text NOT NULL,
    description text NOT NULL DEFAULT '',
    price numeric(14, 2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    original_price numeric(14, 2) DEFAULT 0 CHECK (original_price IS NULL OR original_price >= 0),
    category text NOT NULL DEFAULT 'Elektrónika',
    image text,
    images jsonb NOT NULL DEFAULT '[]'::jsonb,
    image_url jsonb NOT NULL DEFAULT '[]'::jsonb,
    variants text NOT NULL DEFAULT '',
    variants_data jsonb NOT NULL DEFAULT '[]'::jsonb,
    stock integer CHECK (stock IS NULL OR stock >= 0),
    rating numeric(3, 2) NOT NULL DEFAULT 5.00 CHECK (rating >= 0 AND rating <= 5),
    sold integer NOT NULL DEFAULT 0 CHECK (sold >= 0),
    currency text NOT NULL DEFAULT 'USD',
    promo_label text,
    custom_badge text,
    is_active boolean NOT NULL DEFAULT true,
    sort_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

-- Indexes for products
CREATE INDEX IF NOT EXISTS idx_products_category ON public.products (category);
CREATE INDEX IF NOT EXISTS idx_products_created_at ON public.products (created_at DESC);
CREATE INDEX IF NOT EXISTS idx_products_is_active ON public.products (is_active);
CREATE INDEX IF NOT EXISTS idx_products_sort_order ON public.products (sort_order ASC, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_products_variants_data_gin ON public.products USING gin (variants_data);
CREATE INDEX IF NOT EXISTS idx_products_images_gin ON public.products USING gin (images);

-- Trigger sinkronisasi otomatis antara kolom Serprimastore.html & products_rows.sql
CREATE OR REPLACE FUNCTION public.sync_product_fields()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_badge_match text[];
    v_stock_match text[];
    v_badge_val text;
    v_parsed_variants jsonb;
    v_variant_names text;
    v_prefix text := '';
BEGIN
    -- 1. Normalisasi gambar: sinkronkan images <-> image_url <-> image
    IF (NEW.images IS NULL OR NEW.images = '[]'::jsonb) AND NEW.image_url IS NOT NULL THEN
        IF jsonb_typeof(NEW.image_url) = 'array' AND jsonb_array_length(NEW.image_url) > 0 THEN
            NEW.images := NEW.image_url;
        ELSIF jsonb_typeof(NEW.image_url) = 'object' AND (NEW.image_url ? 'urls') AND jsonb_typeof(NEW.image_url->'urls') = 'array' THEN
            NEW.images := NEW.image_url->'urls';
        END IF;
    END IF;

    IF (NEW.images IS NULL OR NEW.images = '[]'::jsonb) AND NEW.image IS NOT NULL AND btrim(NEW.image) <> '' THEN
        NEW.images := jsonb_build_array(btrim(NEW.image));
    END IF;

    IF NEW.images IS NULL THEN
        NEW.images := '[]'::jsonb;
    END IF;

    IF (NEW.image IS NULL OR btrim(NEW.image) = '') AND jsonb_typeof(NEW.images) = 'array' AND jsonb_array_length(NEW.images) > 0 THEN
        NEW.image := NEW.images->>0;
    END IF;

    IF (NEW.image_url IS NULL OR NEW.image_url = '[]'::jsonb) AND jsonb_typeof(NEW.images) = 'array' AND jsonb_array_length(NEW.images) > 0 THEN
        NEW.image_url := NEW.images;
    END IF;

    -- 2. Normalisasi varian: sinkronkan variants (text / JSON string) <-> variants_data (jsonb)
    IF (NEW.variants_data IS NULL OR NEW.variants_data = '[]'::jsonb)
       AND NEW.variants IS NOT NULL
       AND btrim(NEW.variants) LIKE '[%' THEN
        BEGIN
            v_parsed_variants := NEW.variants::jsonb;
            IF jsonb_typeof(v_parsed_variants) = 'array' THEN
                NEW.variants_data := v_parsed_variants;
                NEW.variants := '';
            END IF;
        EXCEPTION WHEN OTHERS THEN
            -- Abaikan jika bukan JSON valid
            NULL;
        END;
    END IF;

    IF NEW.variants_data IS NULL THEN
        NEW.variants_data := '[]'::jsonb;
    END IF;

    IF (NEW.variants IS NULL OR btrim(NEW.variants) = '' OR btrim(NEW.variants) = '[]')
       AND jsonb_typeof(NEW.variants_data) = 'array'
       AND jsonb_array_length(NEW.variants_data) > 0 THEN
        SELECT string_agg(elem->>'name', ', ')
        INTO v_variant_names
        FROM jsonb_array_elements(NEW.variants_data) AS elem
        WHERE COALESCE(elem->>'name', '') <> '';

        NEW.variants := COALESCE(v_variant_names, '');
    ELSIF btrim(COALESCE(NEW.variants, '')) = '[]' THEN
        NEW.variants := '';
    END IF;

    -- 3. Sinkronisasi tag [BADGE:...] dan [STOCK:...] di description <-> custom_badge, promo_label, stock
    NEW.description := COALESCE(NEW.description, '');

    v_badge_match := regexp_match(NEW.description, '\[BADGE:([^\]]*)\]');
    IF v_badge_match IS NOT NULL AND btrim(v_badge_match[1]) <> '' THEN
        NEW.custom_badge := btrim(v_badge_match[1]);
        NEW.promo_label := COALESCE(NULLIF(btrim(NEW.promo_label), ''), NEW.custom_badge);
    ELSE
        v_badge_val := COALESCE(NULLIF(btrim(NEW.custom_badge), ''), NULLIF(btrim(NEW.promo_label), ''));
        IF v_badge_val IS NOT NULL THEN
            NEW.custom_badge := v_badge_val;
            NEW.promo_label := v_badge_val;
            IF NEW.title <> '___SYSTEM_SETTINGS___' THEN
                v_prefix := v_prefix || '[BADGE:' || v_badge_val || ']';
            END IF;
        END IF;
    END IF;

    v_stock_match := regexp_match(NEW.description, '\[STOCK:([0-9]+)\]');
    IF v_stock_match IS NOT NULL THEN
        NEW.stock := v_stock_match[1]::integer;
    ELSIF NEW.stock IS NOT NULL AND NEW.title <> '___SYSTEM_SETTINGS___' THEN
        v_prefix := v_prefix || '[STOCK:' || NEW.stock::text || ']';
    END IF;

    IF v_prefix <> '' THEN
        IF NEW.description = '' THEN
            NEW.description := v_prefix;
        ELSE
            NEW.description := v_prefix || E'\n' || NEW.description;
        END IF;
    END IF;

    IF TG_OP = 'UPDATE' THEN
        NEW.updated_at := now();
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_products_sync_fields ON public.products;
CREATE TRIGGER trg_products_sync_fields
    BEFORE INSERT OR UPDATE ON public.products
    FOR EACH ROW
    EXECUTE FUNCTION public.sync_product_fields();

-- ============================================================================
-- TABLE: public.orders
-- Menyimpan seluruh data checkout, lokasi GPS/Leaflet, metode pembayaran +
-- bukti transfer (|| PROOF:base64), ekspedisi, items JSON, total & status
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.orders (
    id bigint GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    order_code text NOT NULL UNIQUE,
    buyer_name text NOT NULL,
    buyer_address text NOT NULL,
    gps_location text,
    buyer_lat double precision,
    buyer_lng double precision,
    payment_method text NOT NULL DEFAULT 'COD',
    payment_proof text,
    expedition text NOT NULL DEFAULT '',
    items jsonb NOT NULL DEFAULT '[]'::jsonb,
    total_price numeric(14, 2) NOT NULL DEFAULT 0 CHECK (total_price >= 0),
    order_currency text NOT NULL DEFAULT 'USD',
    status text NOT NULL DEFAULT 'Diproses',
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

-- Indexes for orders
CREATE INDEX IF NOT EXISTS idx_orders_order_code ON public.orders (order_code);
CREATE INDEX IF NOT EXISTS idx_orders_status ON public.orders (status);
CREATE INDEX IF NOT EXISTS idx_orders_created_at ON public.orders (created_at DESC);
CREATE INDEX IF NOT EXISTS idx_orders_buyer_name ON public.orders (buyer_name);
CREATE INDEX IF NOT EXISTS idx_orders_items_gin ON public.orders USING gin (items);

CREATE OR REPLACE FUNCTION public.sync_order_fields()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.order_code := upper(btrim(NEW.order_code));

    IF NEW.payment_method LIKE '% || PROOF:%' THEN
        NEW.payment_proof := split_part(NEW.payment_method, ' || PROOF:', 2);
    END IF;

    IF TG_OP = 'UPDATE' THEN
        NEW.updated_at := now();
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_orders_sync_fields ON public.orders;
CREATE TRIGGER trg_orders_sync_fields
    BEFORE INSERT OR UPDATE ON public.orders
    FOR EACH ROW
    EXECUTE FUNCTION public.sync_order_fields();

-- ============================================================================
-- TABLE: public.order_items
-- Tabel relasional detail item pesanan (terisi otomatis dari orders.items)
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.order_items (
    id bigint GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.orders(id) ON DELETE CASCADE,
    product_id uuid REFERENCES public.products(id) ON DELETE SET NULL,
    product_id_raw text,
    product_title text NOT NULL,
    variant_name text NOT NULL DEFAULT 'Default',
    image_url text,
    unit_price numeric(14, 2) NOT NULL DEFAULT 0 CHECK (unit_price >= 0),
    quantity integer NOT NULL DEFAULT 1 CHECK (quantity > 0),
    subtotal numeric(14, 2) GENERATED ALWAYS AS (unit_price * quantity) STORED,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_order_items_order_id ON public.order_items (order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product_id ON public.order_items (product_id);

CREATE OR REPLACE FUNCTION public.sync_order_items_from_json()
RETURNS trigger
LANGUAGE plpgsql
AS $$
DECLARE
    v_item jsonb;
    v_raw_id text;
    v_uuid uuid;
BEGIN
    DELETE FROM public.order_items WHERE order_id = NEW.id;

    IF NEW.items IS NULL OR jsonb_typeof(NEW.items) <> 'array' THEN
        RETURN NEW;
    END IF;

    FOR v_item IN SELECT * FROM jsonb_array_elements(NEW.items)
    LOOP
        v_raw_id := NULLIF(btrim(v_item->>'id'), '');
        v_uuid := NULL;

        IF v_raw_id IS NOT NULL AND v_raw_id ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' THEN
            SELECT id INTO v_uuid FROM public.products WHERE id = v_raw_id::uuid;
        END IF;

        INSERT INTO public.order_items (
            order_id,
            product_id,
            product_id_raw,
            product_title,
            variant_name,
            image_url,
            unit_price,
            quantity
        ) VALUES (
            NEW.id,
            v_uuid,
            v_raw_id,
            COALESCE(NULLIF(v_item->>'title', ''), 'Produk'),
            COALESCE(NULLIF(v_item->>'variant', ''), 'Default'),
            NULLIF(v_item->>'image', ''),
            GREATEST(COALESCE(NULLIF(v_item->>'price', '')::numeric, 0), 0),
            GREATEST(COALESCE(NULLIF(v_item->>'qty', '')::integer, 1), 1)
        );
    END LOOP;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_orders_sync_items ON public.orders;
CREATE TRIGGER trg_orders_sync_items
    AFTER INSERT OR UPDATE OF items ON public.orders
    FOR EACH ROW
    EXECUTE FUNCTION public.sync_order_items_from_json();

-- ============================================================================
-- TABLE: public.order_status_history
-- Riwayat perubahan status pesanan untuk live tracking & audit log
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.order_status_history (
    id bigint GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES public.orders(id) ON DELETE CASCADE,
    order_code text NOT NULL,
    previous_status text,
    new_status text NOT NULL,
    changed_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_order_status_history_order_id ON public.order_status_history (order_id, changed_at DESC);

CREATE OR REPLACE FUNCTION public.log_order_status_change()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO public.order_status_history (order_id, order_code, previous_status, new_status)
        VALUES (NEW.id, NEW.order_code, NULL, NEW.status);
    ELSIF TG_OP = 'UPDATE' AND NEW.status IS DISTINCT FROM OLD.status THEN
        INSERT INTO public.order_status_history (order_id, order_code, previous_status, new_status)
        VALUES (NEW.id, NEW.order_code, OLD.status, NEW.status);
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_orders_status_history ON public.orders;
CREATE TRIGGER trg_orders_status_history
    AFTER INSERT OR UPDATE OF status ON public.orders
    FOR EACH ROW
    EXECUTE FUNCTION public.log_order_status_change();

-- ============================================================================
-- TABLE: public.admin_users
-- Akun Admin & Master Reset (pengganti aman localStorage untuk backend)
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.admin_users (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    username text NOT NULL UNIQUE,
    password_hash text NOT NULL,
    role text NOT NULL DEFAULT 'admin' CHECK (role IN ('admin', 'master')),
    display_name text,
    is_active boolean NOT NULL DEFAULT true,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

DROP TRIGGER IF EXISTS trg_admin_users_updated_at ON public.admin_users;
CREATE TRIGGER trg_admin_users_updated_at
    BEFORE UPDATE ON public.admin_users
    FOR EACH ROW
    EXECUTE FUNCTION public.set_updated_at();

CREATE OR REPLACE FUNCTION public.verify_admin_login(p_username text, p_password text)
RETURNS TABLE (
    authenticated boolean,
    user_id uuid,
    username text,
    role text,
    display_name text
)
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
    v_user public.admin_users%ROWTYPE;
BEGIN
    SELECT * INTO v_user
    FROM public.admin_users a
    WHERE lower(a.username) = lower(btrim(p_username))
      AND a.is_active = true
    LIMIT 1;

    IF v_user.id IS NOT NULL AND v_user.password_hash = crypt(p_password, v_user.password_hash) THEN
        UPDATE public.admin_users SET last_login_at = now() WHERE id = v_user.id;
        RETURN QUERY SELECT true, v_user.id, v_user.username, v_user.role, v_user.display_name;
    ELSE
        RETURN QUERY SELECT false, NULL::uuid, NULL::text, NULL::text, NULL::text;
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION public.reset_admin_credentials(
    p_master_username text,
    p_master_password text,
    p_new_admin_username text,
    p_new_admin_password text
)
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
    v_master public.admin_users%ROWTYPE;
BEGIN
    SELECT * INTO v_master
    FROM public.admin_users a
    WHERE lower(a.username) = lower(btrim(p_master_username))
      AND a.role = 'master'
      AND a.is_active = true
    LIMIT 1;

    IF v_master.id IS NULL OR v_master.password_hash <> crypt(p_master_password, v_master.password_hash) THEN
        RETURN false;
    END IF;

    UPDATE public.admin_users
    SET username = btrim(p_new_admin_username),
        password_hash = crypt(p_new_admin_password, gen_salt('bf'))
    WHERE role = 'admin';

    IF NOT FOUND THEN
        INSERT INTO public.admin_users (username, password_hash, role, display_name)
        VALUES (btrim(p_new_admin_username), crypt(p_new_admin_password, gen_salt('bf')), 'admin', 'Store Admin');
    END IF;

    RETURN true;
END;
$$;

-- ============================================================================
-- VIEWS UNTUK LAPORAN & QUERY BERSIH
-- ============================================================================
CREATE OR REPLACE VIEW public.v_products_active AS
SELECT
    id,
    title,
    description,
    price,
    original_price,
    category,
    image,
    images,
    variants,
    variants_data,
    stock,
    rating,
    sold,
    currency,
    COALESCE(custom_badge, promo_label) AS badge,
    sort_order,
    created_at,
    updated_at
FROM public.products
WHERE is_active = true
  AND title <> '___SYSTEM_SETTINGS___';

CREATE OR REPLACE VIEW public.v_orders_clean AS
SELECT
    id,
    order_code,
    buyer_name,
    buyer_address,
    gps_location,
    buyer_lat,
    buyer_lng,
    split_part(payment_method, ' || PROOF:', 1) AS payment_method_label,
    (payment_method LIKE '% || PROOF:%' OR payment_proof IS NOT NULL) AS has_payment_proof,
    payment_proof,
    expedition,
    items,
    total_price,
    order_currency,
    status,
    created_at,
    updated_at
FROM public.orders;

CREATE OR REPLACE VIEW public.v_sales_summary AS
SELECT
    date_trunc('day', created_at)::date AS order_date,
    order_currency,
    status,
    count(*) AS total_orders,
    COALESCE(sum(total_price), 0) AS gross_revenue
FROM public.orders
GROUP BY 1, 2, 3
ORDER BY 1 DESC, 2;

-- ============================================================================
-- OPSIONAL: KOMPATIBILITAS ROLE POSTGREST / SUPABASE SELF-HOSTED DI DOKPLOY
-- Hanya dijalankan jika role 'anon' / 'authenticated' / 'web_anon' ada.
-- Tidak akan error pada PostgreSQL standar Dokploy.
-- ============================================================================
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'anon') THEN
        GRANT USAGE ON SCHEMA public TO anon;
        GRANT SELECT ON public.shop_settings, public.products, public.v_products_active, public.v_orders_clean TO anon;
        GRANT INSERT, UPDATE, DELETE ON public.products, public.orders, public.shop_settings TO anon;
        GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO anon;
    END IF;

    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'authenticated') THEN
        GRANT USAGE ON SCHEMA public TO authenticated;
        GRANT ALL ON public.shop_settings, public.products, public.orders, public.order_items, public.order_status_history TO authenticated;
        GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO authenticated;
    END IF;

    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'service_role') THEN
        GRANT USAGE ON SCHEMA public TO service_role;
        GRANT ALL ON ALL TABLES IN SCHEMA public TO service_role;
        GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO service_role;
    END IF;

    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'web_anon') THEN
        GRANT USAGE ON SCHEMA public TO web_anon;
        GRANT SELECT, INSERT, UPDATE, DELETE ON public.shop_settings, public.products, public.orders TO web_anon;
        GRANT SELECT ON public.order_items, public.order_status_history, public.v_products_active, public.v_orders_clean, public.v_sales_summary TO web_anon;
        GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO web_anon;
    END IF;
END $$;

-- ============================================================================
-- SERPRIMA ONLINE SHOP - SEED DATA AWAL (DOKPLOY READY)
-- ============================================================================
-- Jalankan setelah 01_schema.sql. Bersifat idempoten (aman dijalankan ulang).
-- ============================================================================

-- 1. Shop Settings (Row Singleton id = 1 sesuai Serprimastore.html)
INSERT INTO public.shop_settings (id, settings_data)
VALUES (
    1,
    '{
      "brandName": "Serprima Online Shop",
      "brandLogoUrl": "https://i.ibb.co/1t3zb4T7/Logo-Serprima-No-Background.png",
      "themeColor": "#e53e3e",
      "imageCompression": "medium",
      "copyrightText": "@Serprima Unipessoal, Lda",
      "systemCraftedText": "System Crafted by DigitalNetCare @copyright",
      "socialWa": "https://wa.me/67074026697",
      "socialFb": "https://www.facebook.com/diáriupost.tl",
      "socialIg": "https://instagram.com/Serprima",
      "socialYt": "https://youtube.com/@mediapromotor",
      "socialTiktok": "https://www.tiktok.com/@furaktl",
      "socialWeb": "https://susesulafasil.blogspot.com",
      "socialEmail": "mailto:dymoreasc@gmail.com",
      "socialPhone": "tel:+67074026697",
      "socialMap": "https://maps.app.goo.gl/vnYjUeuFFBpsf4SY6",
      "socialGdrive": "#",
      "currency": "USD",
      "exchangeRate": 15500,
      "categories": [
        "Moda",
        "Elektrónika",
        "Produtu Dijital",
        "Uma Laran",
        "Asesóriu",
        "Kosmetik",
        "Mekanik"
      ],
      "paymentMethods": [
        {
          "name": "💵 COD (Selu iha Fatin / Bayar di Tempat)",
          "qrCode": ""
        },
        {
          "name": "🏦 BNCTL / Mandiri Bank Transfer",
          "qrCode": "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=BNCTL-SERPRIMA-123456789"
        },
        {
          "name": "📱 MOSAN / Telemor E-Wallet",
          "qrCode": "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=MOSAN-SERPRIMA-74026697"
        }
      ],
      "expeditions": [
        "🛵 Kurir Toko (Area Dili)",
        "🚌 Angkuna / Bus Inter-Distritu",
        "🏪 Foti Rasik iha Loja (Self Pick Up)"
      ],
      "bannerData": {
        "tag": "PROMO LORON NE''E NIAN",
        "title": "Sosa Fasil, Lais no Seguru 100%",
        "subtitle": "Produtu sira ne''ebé auténtiku no ho kualidade aas",
        "images": [
          "https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=800&auto=format&fit=crop&q=80",
          "https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=800&auto=format&fit=crop&q=80",
          "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&auto=format&fit=crop&q=60",
          "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&auto=format&fit=crop&q=60"
        ]
      }
    }'::jsonb
)
ON CONFLICT (id) DO NOTHING;

-- 2. Admin & Master Users (sesuai kredensial default Serprimastore.html)
INSERT INTO public.admin_users (username, password_hash, role, display_name)
VALUES
    ('andredc', crypt('andredc2026', gen_salt('bf')), 'admin', 'Store Admin'),
    ('andre de carvalho', crypt('@02121991', gen_salt('bf')), 'master', 'Master Owner')
ON CONFLICT (username) DO NOTHING;

-- 3. Products Seed (15 produk asli dari products_rows.sql + sinkronisasi otomatis via trigger)
INSERT INTO public.products (
    id, title, description, price, original_price, category,
    image_url, stock, rating, sold, currency, promo_label, variants, created_at
)
VALUES
(
    '521a5964-e01d-4926-bd74-aa5a8c786be2',
    'M32 Mobile Wifi 4G/5G All Operator Wifi Portable 300M High-Speed Internet Wi-Fi Sharing',
    E'Portable WiFi Berbagi Gratis, Jaringan berkecepatan tinggi tanpa latensi\n\nKapan saja, di mana saja Nikmati secara instan. Apakah Anda sedang dalam perjalanan bisnis, menghadiri rapat kerja, atau bepergian, Portable WiFi 4G selalu menjadi teman Anda, menyediakan jaringan yang stabil untuk Anda. Tidak hanya cocok untuk penggunaan di dalam ruangan, tetapi juga untuk penggunaan di luar ruangan, mudah dibawa!',
    25.00, 30.00, 'Elektronik',
    '["https://i.ibb.co/xNL651B/Screenshot-20260228-082849-Shopee.jpg","https://i.ibb.co/s9HfB4DM/Screenshot-20260228-082905-Shopee.jpg","https://i.ibb.co/mrjwgqBN/Screenshot-20260228-082932-Shopee.jpg","https://i.ibb.co/rK4jqVKg/Screenshot-20260228-083006-Shopee.jpg","https://i.ibb.co/S4TZjrSn/Screenshot-20260228-083016-Shopee.jpg","https://i.ibb.co/Z66Nx1PZ/Screenshot-20260228-083045-Shopee.jpg","https://i.ibb.co/rK1Zp22V/Screenshot-20260228-082922-Shopee.jpg","https://i.ibb.co/RkYNnRzm/Screenshot-20260228-082948-Shopee.jpg","https://i.ibb.co/jZbCm6Xy/Screenshot-20260228-083033-Shopee.jpg","https://i.ibb.co/B2P7qP6g/Screenshot-20260228-083226-Shopee.jpg"]'::jsonb,
    0, 4.90, 100, 'USD', '✨ Barang Baru', '[]', '2026-07-10 07:33:16.367+00'
),
(
    '5d0b9c07-a4f5-417e-b049-f3c344965f9a',
    'Advance MIC 207 Double Mic Wireless Recharger untuk Souncard atau Speaker Garansi',
    'Mic wireless elegan dengan body ABS + Metal Mesh Head, nyaman digenggam & kuat. Dilengkapi receiver dengan signal 15dBm dan baterai Li-ion 14500 3.7V 1000mAh. Cocok untuk indoor maupun outdoor, dan bisa dicharge.',
    25.00, 30.00, 'Elektronik',
    '{"urls":["https://i.ibb.co/tpN0KtGx/1777164247190.jpg","https://i.ibb.co/pr6XT5mR/1777164234951.jpg","https://i.ibb.co/jP89F0zD/Screenshot-20260426-093951-Shopee.jpg","https://i.ibb.co/mpyG2Qk/Screenshot-20260426-093939-Shopee.jpg","https://i.ibb.co/sp8tRf50/Screenshot-20260426-093908-Shopee.jpg","https://i.ibb.co/vxqcCHYm/Screenshot-20260426-093856-Shopee.jpg","https://i.ibb.co/wFK14t7x/Screenshot-20260426-093805-Shopee.jpg","https://i.ibb.co/spbY0H1k/Screenshot-20260426-093755-Shopee.jpg","https://i.ibb.co/217dQrNB/Screenshot-20260426-093720-Shopee.jpg","https://i.ibb.co/NzLwsWN/Screenshot-20260426-093729-Shopee.jpg"]}'::jsonb,
    20, 5.00, 380, 'USD', '🔥 Hot Sales', '[]', '2026-07-10 07:33:19.862+00'
),
(
    '5f38be7a-55d5-4095-935a-5dd9505b4a43',
    'EYESEC CCTV Mini 1080P Kamera Wifi Camera Mini Spy Cam Tersembunyi Kamera',
    E'EYESEC CCTV Mini 1080P 500MA Baterai Wireless CCTV Wifi Night Vision Alarm Deteksi Spy Cam WiFi\n\nMini & Portabel\nKamera saku portabel terkecil dapat ditempatkan hampir di mana saja tanpa menarik perhatian yang sangat kecil yang bisa ditaruh di meja, dinding atau plafon. Built-in dengan alas dapat menempel di mana saja anda inginkan.',
    25.00, 30.00, 'Elektronik',
    '["https://i.ibb.co/zWycfTyZ/Screenshot-20260218-185605-Shopee.jpg","https://i.ibb.co/qFFFkC8v/Screenshot-20260218-185617-Shopee.jpg","https://i.ibb.co/hF9np6mF/Screenshot-20260218-185638-Shopee.jpg","https://i.ibb.co/fVy99cBS/Screenshot-20260218-185653-Shopee.jpg","https://i.ibb.co/60tSQZG7/Screenshot-20260218-185706-Shopee.jpg","https://i.ibb.co/84YRNTMc/Screenshot-20260218-185716-Shopee.jpg","https://i.ibb.co/3y7Jpp1S/Screenshot-20260218-185725-Shopee.jpg","https://i.ibb.co/Z1Y1Xqsm/Screenshot-20260218-185756-Shopee.jpg","https://i.ibb.co/PskydFCB/Screenshot-20260218-185809-Shopee.jpg","https://i.ibb.co/DDBPYG2H/Screenshot-20260218-185844-Shopee.jpg"]'::jsonb,
    20, 4.00, 6, 'USD', '✨ Barang Baru', '[]', '2026-07-10 07:33:12.036+00'
),
(
    '63bdcafd-44c5-46f4-bd81-88c2259ffa90',
    'GUYUR Jas Hujan Motor Dewasa Pria Wanita set baju dan celana Mantel Kualitas Terbaik bahan Tebal',
    'Jas hujan ini memiliki bahan yang tebal dan berkualitas. Desainnya menarik dan modern, cocok untuk berbagai kesempatan. Jahitan rapi dan resleting anti air membuat jas hujan ini tahan lama. Ukuran pas di badan dan nyaman dipakai. Ada kantong tambahan di dada dan bagian bawah celana yang praktis. Tersedia Ukuran L, XL dan XXL.',
    25.00, 30.00, 'Fashion',
    '["https://i.ibb.co/XxXm0J68/Screenshot-20260228-063356-Shopee.jpg","https://i.ibb.co/Hfg3YqsV/Screenshot-20260228-063301-Shopee.jpg","https://i.ibb.co/gZBRdJvc/Screenshot-20260228-065311-Shopee.jpg","https://i.ibb.co/fGFzCYKT/Screenshot-20260228-063406-Shopee.jpg","https://i.ibb.co/Gf7Q5Qcr/Screenshot-20260228-063417-Shopee.jpg","https://i.ibb.co/v43QxsK2/Screenshot-20260228-063427-Shopee.jpg","https://i.ibb.co/Y53WZ8w/Screenshot-20260228-063437-Shopee.jpg","https://i.ibb.co/j1sXPrK/Screenshot-20260228-063446-Shopee.jpg","https://i.ibb.co/HpHJgSzK/Screenshot-20260228-063455-Shopee.jpg","https://i.ibb.co/cn3kg25/Screenshot-20260228-063521-Shopee.jpg"]'::jsonb,
    2, 5.00, 200, 'USD', '🔥 Hot Sales', '[]', '2026-07-10 07:33:14.218+00'
),
(
    '712aa745-ceef-4c93-847a-d29e1ca974e2',
    'BARDI CCTV IP Camera Indoor PTZ SYNO 3MP Smart 1080p 360° Kamera Pantau',
    E'BARDI Smart CCTV IP Camera Indoor PTZ SYNO 3MP Kamera ini memiliki fungsi Motion Tracking yang dapat mengikuti pergerakan pada sesuatu yang bergerak didepannya, sehingga semua pergerakan yang terjadi dapat terekam dengan baik. Berikut fiturnya :\n\n1. Slot micro SD suport hingga 128GB\n2. Tidak perlu tarik kabel data\n3. Resolusi 1080p @15FPS\n4. Komunikasi audio duplex 2 arah\n5. Auto night vision ketika gelap\n6. Dapat berputar sampai 355° dan atas bawah 60°\n7. Mudah pasang di plafon atau meja\n8. Tersedia fitur Onvif (Open Network Video Interface Forum) & Webview\n9. Deteksi suara dan gerakan serta terdapat fitur motion tracking\n\nMinat Langsung Check Out Sekarang. Happy Shopping 🛍️🛒',
    45.00, 60.00, 'Elektronik',
    '{"urls":["https://i.ibb.co/Xf01HW1n/1.jpg"]}'::jsonb,
    1, 4.70, 40, 'USD', '✨ Barang Baru', '[]', '2026-07-10 07:33:19.276+00'
),
(
    '75a62f05-5f56-4e5f-b754-3e26150732db',
    'Advance MIC210 Double Mic Wireless Recharger untuk Souncard atau Speaker Garansi',
    E'Deskripsi :\nAdvance Mic Wireless Double MIC-210 Mic ini bisa digunakan di segala jenis penguat suara seperti Speaker/Souncard/Mixer audio/Amplifier Audio. Mic ini menggunakan Jack 6.5mm jika anda menggunakan lubang speaker kecil anda bisa membeli konverter mic 6.5mm to 3.5mm.\n\nSpesifikasi :\nSNR: >92dB\nFrequency response: 40Hz - 15kHz\nBandwith di jalur: 1 MHz\nSensitivitas: -85 dBm\nBaterai: 500 mAh x3\nTingkat stabilitas frekuensi: 25ppm\nKekuatan signal: 4dBm\nUkuran mikrofon: 250 x 50 mm\nAudio Jack: 6.5 mm\nCasing: Plastik Black\n\nPaket include:\n2 microphone wireless Bisa di cas\nReceiver\n3 Baterai Recharging 500 mAh\nKabel tipe C',
    30.00, 32.00, 'Elektronik',
    '["https://i.ibb.co/kg9qnNkL/Screenshot-20260209-222548-Shopee.jpg","https://i.ibb.co/nMPnY73L/Screenshot-20260209-222607-Shopee.jpg","https://i.ibb.co/5hSyTthf/Screenshot-20260209-222557-Shopee.jpg","https://i.ibb.co/NgNhs5zg/Screenshot-20260209-222621-Shopee.jpg","https://i.ibb.co/35RncmBJ/Screenshot-20260209-222629-Shopee.jpg"]'::jsonb,
    20, 5.00, 8, 'USD', '🔥 Hot Sales', '[]', '2026-07-10 07:33:14.947+00'
),
(
    '8468e83b-c825-489b-9fe7-370a8fbf68e6',
    'Antivirus McAfee Total Protection Latest Version | Antivirus PC | Antivirus Komputer | 10 Tahun Original',
    'Produk yang kami jual merupakan produk 100% original, Durasi : 10 Tahun. Dapat Digunakan untuk: 1 Device - 10 Device (Windows 8, 8.1, 10, 11, MAC).',
    10.00, 30.00, 'Produk Digital',
    '["https://i.ibb.co/Q3RnZjvB/1772201806100.jpg"]'::jsonb,
    1000, 5.00, 100, 'USD', '🔥 Hot Sales', '[]', '2026-07-10 07:33:12.754+00'
),
(
    '8d9c096e-2a7c-4de2-b866-c136e9d08111',
    'EZVIZ H6C PRO 3MP Smart Home Pan Tilt IP Camera CCTV Wifi Jarak Jauh Lewat Hp',
    E'Spesifikasi H6C 3MP PRO\nResolusi kamera 3MP 2304x1296 camera resolution Motorized Pan & Tilt for 360° Visual Coverage, Kamera pan-tilt dapat bergerak ke kiri-kanan atau atas bawah IR Night Vision (Up to 10m / 33ft), infrared untuk melihat dalam kondisi gelap.',
    70.00, 80.00, 'Elektronik',
    '["https://i.ibb.co/mCHgMk8t/1776091008470.jpg","https://i.ibb.co/tPpgpj3F/1776089417443.jpg","https://i.ibb.co/B2N1P1Mk/1776089431991.jpg","https://i.ibb.co/LD6JDj5x/1776089444520.jpg","https://i.ibb.co/3yzbZbtC/1776089461903.jpg","https://i.ibb.co/5xwdDsh8/1776089496539.jpg","https://i.ibb.co/0y4FHDNh/1776089513697.jpg","https://i.ibb.co/DPnspH6y/1776089525554.jpg"]'::jsonb,
    1, 4.80, 50, 'USD', '👑 Terlaris', '[]', '2026-07-10 07:33:18.551+00'
),
(
    '9e06054d-c25a-48c2-9e41-7957998266c7',
    'Obeng Ketok Tekiro 11pcs Asli Impact Driver',
    E'Deskripsi\n\n1 pcs Gagang Obeng\n1 Pcs Mata Obeng (+) Panjang PH2 dan PH3\n1 Pcs Mata Obeng (+) Pendek PH2 dan PH3\n1 Pcs Mata Obeng (-) Panjang 8 MM dan 10 MM\n1 Pcs Mata Obeng (-) Pendek 8 MM dan 10 MM\n1 Pcs Mata Obeng Ulir 3 dan 4',
    30.00, 35.00, 'Mekanik',
    '{"urls":["https://i.ibb.co/7NyQvKhj/1783686107519.jpg","https://i.ibb.co/VWgzxTvJ/1783686518760.jpg","https://i.ibb.co/99f1wYcD/1783686154426.jpg","https://i.ibb.co/Y70ynK5Y/1783686051205.jpg","https://i.ibb.co/j9w4PBdy/1783686231784.jpg"]}'::jsonb,
    1, 4.50, 23, 'USD', '✨ Barang Baru', '[]', '2026-07-10 13:32:59.443045+00'
),
(
    'b0609f1a-3412-4de0-abe2-7a3e16ad7751',
    'KS wifi kamera cctv mini tersembunyi Wide Angle CCTV cctv bentuk penyamaran Mini',
    E'Penanda produk :\n✓ Kamera sudut lebar 140 derajat, resolusi HD 1080P\n✓ AP hotspot/koneksi WiFi. Mendukung tampilan jarak jauh nirkabel\n✓ Produk ini dapat merekam video dan suara.\n✓ Kartu penyimpanan 32G dapat menyimpan video selama 640 menit.\n✓ Anda dapat melihat siaran langsung video melalui aplikasi di ponsel.\n✓ Produk ini dapat merekam video pada malam hari.\n✓ Baterai internal, dapat digunakan sepenuhnya secara nirkabel setelah terisi penuh\n✓ Satu aplikasi dapat mengontrol beberapa CCTV secara bersamaan',
    20.00, 25.00, 'Elektronik',
    '["https://i.ibb.co/Dffr5Ncp/Screenshot-20260218-122649-Shopee.jpg","https://i.ibb.co/Hp9r8yXF/Screenshot-20260218-122630-Shopee.jpg","https://i.ibb.co/5CsxjDP/Screenshot-20260218-122622-Shopee.jpg","https://i.ibb.co/prwhgrST/Screenshot-20260218-122606-Shopee.jpg","https://i.ibb.co/rKhV2Z49/Screenshot-20260218-122558-Shopee.jpg","https://i.ibb.co/Pv4q4Jv7/Screenshot-20260218-122547-Shopee.jpg","https://i.ibb.co/Z63zmZ0m/Screenshot-20260218-122519-Shopee.jpg","https://i.ibb.co/TxKqMPVC/Screenshot-20260218-122509-Shopee.jpg","https://i.ibb.co/cX7c1qcJ/Screenshot-20260218-122453-Shopee.jpg","https://i.ibb.co/5XctQFZP/Screenshot-20260218-122434-Shopee.jpg"]'::jsonb,
    10, 4.70, 3, 'USD', '👑 Terlaris', '[]', '2026-07-10 07:33:11.327+00'
),
(
    'c042708f-5e66-4c6d-846a-2d4052adb7f4',
    'Goojodoq 10 inch Backlit Backlight Wireless Keyboard LED Colorful Bluetooth Keyboard',
    'Keyboard Lampu Latar LED Warna-warni. Keyboard Lampu Latar RGB Warna Gradien, Efek pencahayaan RGB warna gradien baru, pengalaman mengetik yang nyaman. Cocok untuk Android/iOS/sistem Windows Tablet/Smartphone/Laptop.',
    19.00, 25.00, 'Elektronik',
    '["https://i.ibb.co/VcfVv0y1/1776082048388.jpg","https://i.ibb.co/fz3JP89n/1776082064076.jpg","https://i.ibb.co/67tDzxm4/1776082080523.jpg","https://i.ibb.co/nsL4hsvf/1776082098123.jpg","https://i.ibb.co/99M6PTwh/1776082141129.jpg"]'::jsonb,
    0, 4.20, 50, 'USD', '✨ Barang Baru', '[]', '2026-07-10 07:33:17.091+00'
),
(
    'c243a01b-8cb6-434f-bd79-28551126909c',
    'ASADTSU Jas Hujan Ransel Turtle Pack Setelan Dewasa Pria Wanita',
    'Jas hujan ini memiliki bahan yang tebal dan tidak kaku. Nyaman dipakai dan tidak panas saat digunakan. Ukuran pas dan sesuai dengan tubuh. Elastis dan fleksibel, cocok untuk berbagai aktivitas. Desainnya keren dengan tambahan tas penyimpanan. Ready ukuran All Size.',
    25.00, 30.00, 'Fashion',
    '["https://i.ibb.co/yc0FKCg0/Screenshot-20260228-070116-Shopee.jpg","https://i.ibb.co/MxGcGF1M/Screenshot-20260228-065311-Shopee.jpg","https://i.ibb.co/7JBMz9xw/Screenshot-20260228-070130-Shopee.jpg","https://i.ibb.co/5gvJbfYw/Screenshot-20260228-070144-Shopee.jpg","https://i.ibb.co/YTYCwdXQ/Screenshot-20260228-070232-Shopee.jpg","https://i.ibb.co/wZtPcG70/Screenshot-20260228-070245-Shopee.jpg","https://i.ibb.co/F4QRZNhM/Screenshot-20260228-070317-Shopee.jpg","https://i.ibb.co/sJQGZ81G/Screenshot-20260228-070341-Shopee.jpg","https://i.ibb.co/JRLFxS9S/Screenshot-20260228-070358-Shopee.jpg","https://i.ibb.co/jPzvjG0V/Screenshot-20260228-070413-Shopee.jpg"]'::jsonb,
    1, 5.00, 249, 'USD', '👑 Terlaris', '[]', '2026-07-10 07:33:15.635+00'
),
(
    'c8553ce5-59ba-44c1-b5ab-16514c9c41d6',
    'Kormesic 5% Minoxidil Biotin Hair Shampoo',
    E'Deskripsi Produk\n\nPaket Perawatan Rambut Lengkap 3in1: Shampoo + Conditioner + Serum Spray Penyubur Rambut Cocok untuk kamu yang ingin memiliki rambut sehat, lembut, berkilau dan terawat dari akar hingga ujung rambut.',
    7.00, 10.00, 'Kosmetik',
    '{"urls":["https://i.ibb.co/BVPCVcKr/1783688100270.jpg","https://i.ibb.co/Jwd4kwCb/1783688152876.jpg","https://i.ibb.co/ks4xXcVL/1783688215278.jpg","https://i.ibb.co/ZzdpWHmb/1783688241134.jpg","https://i.ibb.co/5W4RdJs7/1783688286096.jpg","https://i.ibb.co/6cvb6Gc8/1783688332002.jpg","https://i.ibb.co/nMsPSSXF/1783688402801.jpg","https://i.ibb.co/QvYz1bnT/1783688443980.jpg"]}'::jsonb,
    10, 4.90, 45, 'USD', '✨ Barang Baru',
    '[{"name": "Kormesic 5% Minoxidil Biotin Hair Serum", "image": "https://i.ibb.co/nqNcYvZV/1783688264943.jpg", "price": 4}]',
    '2026-07-10 13:48:08.657159+00'
),
(
    'd22d39b3-b8f3-4ae4-b40b-3832fbded310',
    'Xiaomi 18W Power Bank 30000mAh Pengisian Daya Berkapasitas Tinggi | Sel baterai',
    E'Xiaomi 18W Power Bank 30000mAh. Kapasitas ultra-tinggi 30.000 mAh, isi daya sekali dan gunakan selama 10 hari. Kompatibel dengan berbagai merek smartphone dan tablet, sesuai dengan kebutuhan para pelaku perjalanan, kurir, fotografer, dan live streamer luar ruangan. Dapat mengisi daya pada tiga perangkat secara bersamaan seperti Smartphone, senter, dan kamera. Dua port USB-A dan satu port USB-C, semuanya mendukung pengisian daya cepat 18 W MAKS multi-protokol. Chip sirkuit berkualitas tinggi, keamanan yang lebih baik untuk penggunaan sehari-hari.',
    35.00, 40.00, 'Elektronik',
    '["https://i.ibb.co/cc8GPJRR/Screenshot-20260228-061602-Shopee.jpg","https://i.ibb.co/8gtFcpP4/Screenshot-20260228-061627-Shopee.jpg","https://i.ibb.co/HDLprtMy/Screenshot-20260228-061637-Shopee.jpg","https://i.ibb.co/zHPk3F9H/Screenshot-20260228-061646-Shopee.jpg","https://i.ibb.co/Y4D04GrW/Screenshot-20260228-061656-Shopee.jpg","https://i.ibb.co/9HvF6JrT/Screenshot-20260228-061710-Shopee.jpg"]'::jsonb,
    0, 5.00, 0, 'USD', '⏳ Pre-Order',
    '[{"name": "Xiaomi Redmi 20000mAh 18W Fast Charge Power Bank | Dual Output & Input", "image": "https://i.ibb.co/wZhb4gSx/id-11134201-7rash-m3suypcnaxsg49-1.jpg", "price": 30}]',
    '2026-07-10 07:33:13.487+00'
),
(
    'd2c7410c-cde3-4c4b-a042-ce7a09c4e698',
    'Franwell UPS 5V 12V untuk CCTV Modem Tetap Nyala 6 Jam Saat Mati Lampu',
    E'Franwell UPS 5V & 12V - Tetap Nyala 6 Jam Saat Mati Lampu, CCTV Tetap Rekam, Rumah Aman. Mati lampu mendadak bisa membuat CCTV dan modem langsung mati, rekaman hilang, dan rumah menjadi rawan maling. Dengan Franwell UPS, perangkat Anda tetap menyala hingga enam jam saat listrik padam, menjaga keamanan rumah dan bisnis tanpa henti. Tersedia dua versi output. Versi 5V dilengkapi dua port yaitu USB dan Type-C dengan kapasitas baterai 3000mAh, cocok untuk CCTV indoor, modem, dan router mini. Versi 12V menggunakan port DC, cocok untuk CCTV outdoor dan perangkat 12V lainnya.',
    15.00, 20.00, 'Elektronik',
    '["https://i.ibb.co/qFY2wrJr/1776083895007.jpg","https://i.ibb.co/Xr3MRB3x/1776083911969.jpg","https://i.ibb.co/hFWxjhFL/1776083967386.jpg","https://i.ibb.co/1fjq3Mgq/1776083984859.jpg","https://i.ibb.co/0d8Qm5g/1776084005402.jpg","https://i.ibb.co/Wpt7YJKs/1776084034533.jpg","https://i.ibb.co/r2Y2s0rq/1776084072273.jpg","https://i.ibb.co/0pkQ8XQD/1776084179985.jpg"]'::jsonb,
    0, 4.20, 20, 'USD', '🔥 Hot Sales', '[]', '2026-07-10 07:33:17.822+00'
)
ON CONFLICT (id) DO NOTHING;

-- 4. Sample Order Seed (dari DUMMY_ORDERS di Serprimastore.html agar fitur Tracking & Admin Order langsung bisa diuji)
INSERT INTO public.orders (
    order_code, buyer_name, buyer_address, gps_location, buyer_lat, buyer_lng,
    payment_method, expedition, items, total_price, order_currency, status
)
VALUES (
    '#SERP-1001',
    'Maria da Silva',
    'Rua Avenida Portugal, Dili',
    'https://www.google.com/maps/dir/Dili,+Timor-Leste/-8.556856,125.560314',
    -8.556856,
    125.560314,
    '🏦 BNCTL / Mandiri Bank Transfer',
    '🛵 Kurir Toko (Area Dili)',
    '[{"id":"5d0b9c07-a4f5-417e-b049-f3c344965f9a","title":"Advance MIC 207 Double Mic Wireless Recharger untuk Souncard atau Speaker Garansi","variant":"Default","image":"https://i.ibb.co/tpN0KtGx/1777164247190.jpg","price":25,"qty":1}]'::jsonb,
    25.00,
    'USD',
    'Diproses'
)
ON CONFLICT (order_code) DO NOTHING;

COMMIT;
