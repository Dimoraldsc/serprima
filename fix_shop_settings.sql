-- ============================================================================
-- SERPRIMA STORE - MIGRASI & PERBAIKAN TABEL public.shop_settings (DOKPLOY)
-- Database: serprima_store | Owner: serprima_admin
-- Mencakup seluruh kolom inti & kolom tambahan yang dikirim/dibaca index.html
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.shop_settings (
    id integer PRIMARY KEY DEFAULT 1,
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

ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS id integer DEFAULT 1;
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS settings_data jsonb NOT NULL DEFAULT '{}'::jsonb;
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
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS created_at timestamptz NOT NULL DEFAULT now();
ALTER TABLE public.shop_settings ADD COLUMN IF NOT EXISTS updated_at timestamptz NOT NULL DEFAULT now();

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
