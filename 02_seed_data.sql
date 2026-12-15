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
