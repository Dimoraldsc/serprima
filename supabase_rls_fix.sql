-- Jalankan file SQL ini di Supabase Dashboard -> SQL Editor
-- untuk memperbaiki error: "new row violates row-level security policy for table shop_settings"
-- serta mengizinkan sinkronisasi shop_settings, products, dan orders ke semua device klien & incognito.

DO $$
BEGIN
    IF to_regclass('public.shop_settings') IS NOT NULL THEN
        EXECUTE 'ALTER TABLE public.shop_settings ENABLE ROW LEVEL SECURITY';
        EXECUTE 'DROP POLICY IF EXISTS "Allow public shop_settings access" ON public.shop_settings';
        EXECUTE 'CREATE POLICY "Allow public shop_settings access" ON public.shop_settings FOR ALL TO anon, authenticated USING (true) WITH CHECK (true)';
    END IF;

    IF to_regclass('public.products') IS NOT NULL THEN
        EXECUTE 'ALTER TABLE public.products ENABLE ROW LEVEL SECURITY';
        EXECUTE 'DROP POLICY IF EXISTS "Allow public products access" ON public.products';
        EXECUTE 'CREATE POLICY "Allow public products access" ON public.products FOR ALL TO anon, authenticated USING (true) WITH CHECK (true)';
    END IF;

    IF to_regclass('public.orders') IS NOT NULL THEN
        EXECUTE 'ALTER TABLE public.orders ENABLE ROW LEVEL SECURITY';
        EXECUTE 'DROP POLICY IF EXISTS "Allow public orders access" ON public.orders';
        EXECUTE 'CREATE POLICY "Allow public orders access" ON public.orders FOR ALL TO anon, authenticated USING (true) WITH CHECK (true)';
    END IF;
END $$;
