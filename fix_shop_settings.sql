-- ============================================================================
-- SERPRIMA STORE - MIGRASI & PERBAIKAN TABEL public.shop_settings (DOKPLOY)
-- Database: serprima_store | Owner: serprima_admin
-- Kolom yang digunakan oleh index.html saat SELECT / UPDATE / UPSERT:
--   - id            integer PRIMARY KEY DEFAULT 1
--   - settings_data jsonb (berisi branding toko, banner, pembayaran, & aiAgent)
--   - created_at    timestamptz
--   - updated_at    timestamptz
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.shop_settings (
    id integer PRIMARY KEY DEFAULT 1,
    settings_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.shop_settings
    ADD COLUMN IF NOT EXISTS id integer DEFAULT 1;

ALTER TABLE public.shop_settings
    ADD COLUMN IF NOT EXISTS settings_data jsonb NOT NULL DEFAULT '{}'::jsonb;

ALTER TABLE public.shop_settings
    ADD COLUMN IF NOT EXISTS created_at timestamptz NOT NULL DEFAULT now();

ALTER TABLE public.shop_settings
    ADD COLUMN IF NOT EXISTS updated_at timestamptz NOT NULL DEFAULT now();

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_constraint
        WHERE conrelid = 'public.shop_settings'::regclass
          AND contype = 'p'
    ) THEN
        ALTER TABLE public.shop_settings ADD PRIMARY KEY (id);
    END IF;
END $$;

ALTER TABLE public.shop_settings OWNER TO serprima_admin;

GRANT USAGE ON SCHEMA public TO PUBLIC;
GRANT ALL ON ALL TABLES IN SCHEMA public TO PUBLIC;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO PUBLIC;

NOTIFY pgrst, 'reload schema';
