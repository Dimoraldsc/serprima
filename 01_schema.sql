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

-- RLS Policies untuk Supabase (anon & authenticated)
ALTER TABLE public.shop_settings ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Allow public shop_settings access" ON public.shop_settings;
CREATE POLICY "Allow public shop_settings access" ON public.shop_settings FOR ALL TO anon, authenticated USING (true) WITH CHECK (true);

ALTER TABLE public.products ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Allow public products access" ON public.products;
CREATE POLICY "Allow public products access" ON public.products FOR ALL TO anon, authenticated USING (true) WITH CHECK (true);

ALTER TABLE public.orders ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Allow public orders access" ON public.orders;
CREATE POLICY "Allow public orders access" ON public.orders FOR ALL TO anon, authenticated USING (true) WITH CHECK (true);
