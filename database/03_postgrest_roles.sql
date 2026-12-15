-- ============================================================================
-- OPSIONAL: SETUP ROLE POSTGREST UNTUK DOKPLOY
-- Jalankan file ini HANYA jika Anda ingin mengekspos PostgreSQL Dokploy
-- langsung ke Serprimastore.html menggunakan PostgREST (tanpa backend custom).
-- Ganti password 'GANTI_PASSWORD_AUTHENTICATOR_YANG_KUAT' sebelum menjalankan.
-- ============================================================================

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'web_anon') THEN
        CREATE ROLE web_anon NOLOGIN;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'authenticator') THEN
        CREATE ROLE authenticator NOINHERIT LOGIN PASSWORD 'GANTI_PASSWORD_AUTHENTICATOR_YANG_KUAT';
    END IF;
END $$;

GRANT web_anon TO authenticator;

GRANT USAGE ON SCHEMA public TO web_anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.shop_settings, public.products, public.orders TO web_anon;
GRANT SELECT ON public.order_items, public.order_status_history, public.v_products_active, public.v_orders_clean, public.v_sales_summary TO web_anon;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO web_anon;
