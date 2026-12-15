<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Serprima - Belanja Mudah & Cepat</title>
    
    <!-- Open Graph Tags -->
    <meta name="description" content="Katalog Produk Terlaris - Belanja Mudah, Cepat. | Find your dream products | Sosa Matenek & Lais.">
    <meta property="og:title" content="Serprima - Belanja Cerdas & Cepat (Smart Shopping)">
    <meta property="og:description" content="Temukan berbagai produk impianmu (Find your dream products) | Sosa Matenek & Lais | Compras Inteligentes.">
    <meta property="og:type" content="website">
    <meta property="og:site_name" content="Serprima">
  
    <!-- External Libraries CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
    
    <!-- Leaflet.js Interactive Maps CDN -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

    <style>
        /* BLOGGER TEMPLATE OVERRIDE & STABILITY ISOLATION RESETS */
        html, body {
            margin: 0 !important;
            padding: 0 !important;
            width: 100% !important;
            min-height: 100vh !important;
            overflow-x: hidden !important;
            background-color: #f8fafc !important;
            -webkit-text-size-adjust: 100%;
        }
        *, ::before, ::after {
            box-sizing: border-box !important;
        }

        /* Neutralize standard Blogger wrapper constraints */
        .main, .widget, .post, .post-body, .entry-content, 
        #main-wrapper, #outer-wrapper, #content-wrapper, .content-outer, .region-inner {
            padding: 0 !important;
            margin: 0 !important;
            max-width: 100% !important;
            width: 100% !important;
            border: none !important;
            background: transparent !important;
            float: none !important;
        }

        #app-container {
            width: 100% !important;
            max-width: 100% !important;
            margin: 0 !important;
            padding: 0 !important;
            min-height: 100vh !important;
            box-sizing: border-box !important;
        }

        img {
            max-width: 100%;
            height: auto;
        }

        :root {
            --theme-primary: #e53e3e;
            --theme-hover: #c53030;
            --theme-light: rgba(229, 62, 62, 0.1);
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: #f8fafc;
            color: #1e293b;
        }
        .bg-serprima {
            background-color: var(--theme-primary) !important;
        }
        .text-serprima {
            color: var(--theme-primary) !important;
        }
        .border-serprima {
            border-color: var(--theme-primary) !important;
        }
        .focus-ring-serprima:focus {
            --tw-ring-color: var(--theme-primary) !important;
            border-color: var(--theme-primary) !important;
        }
        ::selection {
            background-color: var(--theme-primary);
            color: #ffffff;
        }
        .custom-scrollbar::-webkit-scrollbar {
            width: 5px;
            height: 5px;
        }
        .custom-scrollbar::-webkit-scrollbar-track {
            background: #f1f1f1;
        }
        .custom-scrollbar::-webkit-scrollbar-thumb {
            background: #cbd5e1;
            border-radius: 4px;
        }
        .custom-scrollbar::-webkit-scrollbar-thumb:hover {
            background: #94a3b8;
        }
        @keyframes pulse-fast {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.4; }
        }
        .animate-skeleton {
            animation: pulse-fast 1.2s cubic-bezier(0.4, 0, 0.6, 1) infinite;
        }
        #tracking-leaflet-map {
            height: 240px;
            width: 100%;
            border-radius: 1rem;
            z-index: 10;
        }

        /* Dark Mode Styling Overrides */
        body.dark-mode, body.dark-mode #app-container {
            background-color: #0f172a !important;
            color: #f8fafc !important;
        }
        body.dark-mode .bg-white {
            background-color: #1e293b !important;
            color: #f8fafc !important;
        }
        body.dark-mode .bg-gray-50, body.dark-mode .bg-slate-50, body.dark-mode .bg-slate-100 {
            background-color: #334155 !important;
            color: #f8fafc !important;
        }
        body.dark-mode .text-gray-800, body.dark-mode .text-gray-900, body.dark-mode .text-gray-700 {
            color: #f1f5f9 !important;
        }
        body.dark-mode .text-gray-600, body.dark-mode .text-gray-500, body.dark-mode .text-gray-400 {
            color: #cbd5e1 !important;
        }
        body.dark-mode .border, body.dark-mode .border-t, body.dark-mode .border-b, body.dark-mode .border-l-4 {
            border-color: #475569 !important;
        }
        body.dark-mode input, body.dark-mode select, body.dark-mode textarea {
            background-color: #1e293b !important;
            color: #f8fafc !important;
            border-color: #475569 !important;
        }
        body.dark-mode .cat-btn.bg-white {
            background-color: #1e293b !important;
            color: #cbd5e1 !important;
            border-color: #475569 !important;
        }
        body.dark-mode footer {
            background-color: #0f172a !important;
            border-color: #1e293b !important;
        }
        body.dark-mode .bg-gray-100 {
            background-color: #334155 !important;
            color: #f8fafc !important;
        }
    </style>
</head>
<body class="bg-gray-50 flex flex-col min-h-screen">

    <!-- INITIAL SPLASH SCREEN LOADER -->
    <div id="splash-screen" class="fixed inset-0 z-[100] bg-white flex flex-col items-center justify-center transition-all duration-700 ease-in-out">
        <div class="relative flex flex-col items-center">
            <!-- Animated Logo Container -->
            <div id="splash-logo-container" class="w-24 h-24 sm:w-32 sm:h-32 mb-5 bg-gray-50 rounded-full flex items-center justify-center shadow-lg border-4 border-gray-100 overflow-hidden p-2 relative animate-[pulse_2s_ease-in-out_infinite]">
                <i class="fa-solid fa-bag-shopping text-4xl text-gray-300"></i>
            </div>
            
            <!-- Greeting & Brand Name -->
            <h2 class="text-xl sm:text-2xl font-black text-gray-800 tracking-tight text-center flex flex-col items-center">
                <span id="splash-welcome-text" data-i18n="splash_welcome" class="block text-xs sm:text-sm font-semibold text-gray-400 mb-1 tracking-widest uppercase transition-opacity duration-300">Benvindu Mai</span>
                <span id="splash-brand-name" class="text-serprima drop-shadow-sm">Serprima</span>
            </h2>
            
            <!-- Loading Dots -->
            <div class="mt-8 flex gap-1.5">
                <div class="w-2.5 h-2.5 rounded-full bg-serprima animate-bounce"></div>
                <div class="w-2.5 h-2.5 rounded-full bg-serprima animate-bounce" style="animation-delay: 0.15s"></div>
                <div class="w-2.5 h-2.5 rounded-full bg-serprima animate-bounce" style="animation-delay: 0.3s"></div>
            </div>
        </div>
    </div>

    <!-- MAIN CONTAINER -->
    <div id="app-container" class="min-h-screen w-full flex flex-col bg-gray-50 text-gray-800 font-sans">
        
        <!-- HEADER TOP BAR -->
        <header class="bg-serprima text-white sticky top-0 z-40 shadow-md transition-colors duration-300">
            <div class="max-w-6xl mx-auto px-4 py-3 flex flex-wrap items-center justify-between gap-3">
                <!-- Brand Logo & Name -->
                <a href="#" onclick="showSection('home')" id="header-brand-container" class="flex items-center gap-2 text-2xl font-black tracking-tight text-white cursor-pointer">
                    <i class="fa-solid fa-bag-shopping"></i>
                    <span id="header-brand-name">Serprima</span>
                </a>

                <!-- Search Input -->
                <div class="flex-1 max-w-md mx-2">
                    <div class="relative">
                        <input type="text" id="search-input" onkeyup="handleSearch()" data-i18n-placeholder="search_placeholder" placeholder="Buka produtu iha ne'e..." 
                            class="w-full pl-4 pr-10 py-1.5 text-sm rounded-full text-gray-800 focus:outline-none shadow-inner">
                        <button class="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-serprima">
                            <i class="fa-solid fa-magnifying-glass"></i>
                        </button>
                    </div>
                </div>

                <!-- Navigation Action Controls -->
                <div class="flex items-center gap-2 sm:gap-3 text-xs sm:text-sm font-medium">
                    <!-- Language Picker -->
                    <div class="relative">
                        <select id="lang-selector" onchange="changeLanguage(this.value)" class="bg-black/20 text-white border border-white/30 rounded-lg px-2 py-1 focus:outline-none cursor-pointer font-bold">
                            <option value="tl" selected class="text-gray-900">🇹🇱 TL</option>
                            <option value="id" class="text-gray-900">🇮🇩 ID</option>
                            <option value="en" class="text-gray-900">🇬🇧 EN</option>
                            <option value="pt" class="text-gray-900">🇵🇹 PT</option>
                        </select>
                    </div>

                    <!-- Dark / Light Mode Toggle Button -->
                    <button onclick="toggleDarkMode()" id="dark-mode-toggle-btn" class="hover:opacity-90 flex items-center justify-center bg-black/20 hover:bg-black/30 p-2 rounded-full transition cursor-pointer" title="Modu Nakukun / Naroman (Dark/Light)">
                        <i class="fa-solid fa-moon text-yellow-300 text-sm"></i>
                    </button>

                    <!-- Beranda Button -->
                    <button onclick="showSection('home')" class="hover:text-red-100 flex items-center gap-1 cursor-pointer">
                        <i class="fa-solid fa-house"></i>
                        <span class="hidden sm:inline" data-i18n="nav_home">Varanda</span>
                    </button>

                    <!-- Order Tracking Button -->
                    <button onclick="openTrackingModal()" class="hover:opacity-90 flex items-center gap-1 bg-black/20 hover:bg-black/30 px-2.5 py-1 rounded-full transition cursor-pointer">
                        <i class="fa-solid fa-truck-fast text-yellow-300"></i>
                        <span class="hidden sm:inline" data-i18n="nav_track">Rastreia</span>
                    </button>

                    <!-- Cart Button -->
                    <button onclick="openCartModal()" class="relative hover:opacity-90 flex items-center gap-1 bg-black/20 px-2.5 py-1 rounded-full cursor-pointer">
                        <i class="fa-solid fa-cart-shopping"></i>
                        <span class="hidden sm:inline" data-i18n="nav_cart">Kariñu</span>
                        <span id="cart-badge" class="bg-yellow-400 text-red-900 font-bold text-[10px] px-1.5 py-0.2 rounded-full hidden">0</span>
                    </button>

                    <button onclick="openAdminModal()" class="bg-yellow-500 hover:bg-yellow-600 text-red-950 px-3 py-1 rounded-full font-bold shadow-sm transition cursor-pointer">
                        <i class="fa-solid fa-user-lock mr-1"></i>
                        <span data-i18n="nav_admin">Painel Admin</span>
                    </button>
                </div>
            </div>
        </header>

        <!-- MAIN CONTENT AREA -->
        <main class="flex-1 max-w-6xl w-full mx-auto px-4 py-5 space-y-6">

            <!-- HERO BANNER CAROUSEL SLIDER -->
            <div id="hero-banner-container" class="relative rounded-2xl overflow-hidden shadow-xl bg-serprima text-white h-60 sm:h-72 md:h-80 w-full flex items-center transition-colors duration-300">
                <div id="banner-slides-wrapper" class="w-full h-full relative">
                    <!-- Slides populated dynamically -->
                </div>

                <button onclick="prevBannerSlide()" class="absolute left-3 top-1/2 -translate-y-1/2 bg-black/40 hover:bg-black/70 text-white w-9 h-9 rounded-full flex items-center justify-center transition z-20 cursor-pointer shadow backdrop-blur-sm">
                    <i class="fa-solid fa-chevron-left text-sm"></i>
                </button>
                <button onclick="nextBannerSlide()" class="absolute right-3 top-1/2 -translate-y-1/2 bg-black/40 hover:bg-black/70 text-white w-9 h-9 rounded-full flex items-center justify-center transition z-20 cursor-pointer shadow backdrop-blur-sm">
                    <i class="fa-solid fa-chevron-right text-sm"></i>
                </button>

                <div id="banner-dots-container" class="absolute bottom-3 left-1/2 -translate-x-1/2 flex items-center gap-1.5 z-20">
                    <!-- Dots generated dynamically -->
                </div>
            </div>

            <!-- CATEGORY FILTER PILLS -->
            <div id="client-category-container" class="flex items-center gap-2 overflow-x-auto pb-2 custom-scrollbar text-sm font-medium">
                <!-- Categories populated dynamically via JS -->
            </div>

            <!-- SECTION TITLE -->
            <div class="flex items-center justify-between pt-2">
                <h2 class="text-xl font-bold text-gray-800 border-l-4 border-serprima pl-3">
                    <span data-i18n="catalog_title">Katálogu Produtu</span>
                </h2>
                <button onclick="loadProducts()" class="text-xs text-serprima font-semibold hover:underline flex items-center gap-1 cursor-pointer">
                    <i class="fa-solid fa-arrows-rotate"></i>
                    <span data-i18n="refresh_btn">Regenera</span>
                </button>
            </div>

            <!-- PRODUCT GRID -->
            <div id="product-grid" class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4 sm:gap-6">
                <!-- Products populated dynamically -->
            </div>

        </main>

        <!-- FOOTER -->
        <footer class="bg-white border-t mt-12 py-8 text-center text-xs text-gray-500">
            <div class="max-w-6xl mx-auto px-4 space-y-4">
                <p id="footer-brand-title" class="font-bold text-sm text-gray-700">Serprima Online Shop</p>
                <!-- Social & Contact Circular Icon Bar (10 Icons) -->
                <div class="flex justify-center items-center gap-2.5 sm:gap-3 py-1 flex-wrap">
                    <a id="footer-wa" href="https://wa.me/67074026697" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#25D366] text-white flex items-center justify-center text-lg shadow hover:scale-110 transition cursor-pointer" title="WhatsApp"><i class="fa-brands fa-whatsapp"></i></a>
                    <a id="footer-fb" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#1877F2] text-white flex items-center justify-center text-base shadow hover:scale-110 transition cursor-pointer" title="Facebook"><i class="fa-brands fa-facebook-f"></i></a>
                    <a id="footer-ig" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#E4405F] text-white flex items-center justify-center text-lg shadow hover:scale-110 transition cursor-pointer" title="Instagram"><i class="fa-brands fa-instagram"></i></a>
                    <a id="footer-yt" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#FF0000] text-white flex items-center justify-center text-base shadow hover:scale-110 transition cursor-pointer" title="YouTube"><i class="fa-brands fa-youtube"></i></a>
                    <a id="footer-tiktok" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#000000] text-white flex items-center justify-center text-base shadow hover:scale-110 transition cursor-pointer" title="TikTok"><i class="fa-brands fa-tiktok"></i></a>
                    <a id="footer-web" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#4A90E2] text-white flex items-center justify-center text-base shadow hover:scale-110 transition cursor-pointer" title="Website"><i class="fa-solid fa-globe"></i></a>
                    <a id="footer-email" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#475569] text-white flex items-center justify-center text-base shadow hover:scale-110 transition cursor-pointer" title="Email"><i class="fa-solid fa-envelope"></i></a>
                    <a id="footer-phone" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#0284C7] text-white flex items-center justify-center text-base shadow hover:scale-110 transition cursor-pointer" title="Telepon"><i class="fa-solid fa-phone"></i></a>
                    <a id="footer-map" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#EF4444] text-white flex items-center justify-center text-base shadow hover:scale-110 transition cursor-pointer" title="Lokasi Map"><i class="fa-solid fa-map-location-dot"></i></a>
                    <a id="footer-gdrive" href="#" target="_blank" class="w-9 h-9 sm:w-10 sm:h-10 rounded-full bg-[#0F9D58] text-white flex items-center justify-center text-base shadow hover:scale-110 transition cursor-pointer" title="Google Drive / File Download"><i class="fa-brands fa-google-drive"></i></a>
                </div>

                <div id="footer-custom-copyright" class="text-center text-[11px] text-gray-400 mt-4 p-2 border-t border-gray-100">
                    @Serprima Unipessoal, Lda
                </div>
                
                <div id="footer-system-crafted" class="text-center text-[11px] text-gray-400 mt-8 p-2 border-t border-gray-100">
                    System Crafted by DigitalNetCare @copyright
                </div>
            </div>
        </footer>

    </div>

    <!-- PRODUCT DETAIL MODAL -->
    <div id="product-detail-modal" class="fixed inset-0 bg-black/60 z-50 flex items-center justify-center p-4 hidden backdrop-blur-sm">
        <div class="bg-white rounded-2xl max-w-lg w-full overflow-hidden shadow-2xl transform transition-all flex flex-col max-h-[90vh]">
            <div class="p-4 border-b flex justify-between items-center bg-gray-50">
                <h3 class="font-bold text-gray-800 text-lg truncate flex-1" id="modal-product-category">Detail Produtu</h3>
                <div class="flex items-center gap-2">
                    <button id="modal-share-btn" class="text-gray-500 hover:text-blue-600 text-base p-1.5 cursor-pointer bg-white border rounded-lg shadow-sm transition" title="Salin Link Produk">
                        <i class="fa-solid fa-link"></i>
                    </button>
                    <button onclick="closeProductDetailModal()" class="text-gray-400 hover:text-gray-700 text-xl font-bold p-1 cursor-pointer">
                        <i class="fa-solid fa-xmark"></i>
                    </button>
                </div>
            </div>

            <div class="p-5 overflow-y-auto custom-scrollbar space-y-4 flex-1">
                <div id="modal-main-img-container" class="w-full h-80 sm:h-96 bg-slate-100 rounded-xl overflow-hidden relative border flex items-center justify-center p-3 touch-pan-y select-none cursor-grab active:cursor-grabbing" 
                    ontouchstart="handleTouchStart(event)" ontouchend="handleTouchEnd(event)" 
                    onmousedown="handleTouchStart(event)" onmouseup="handleTouchEnd(event)">
                    <img id="modal-product-img" src="" alt="" draggable="false"
                        onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';"
                        class="max-w-full max-h-full object-contain transition-all duration-300 drop-shadow-sm">
                    <span id="modal-product-badge" data-i18n="new_arrival" class="absolute top-3 left-3 bg-serprima text-white font-bold text-xs px-2.5 py-1 rounded-md shadow">
                        Sasan Foun
                    </span>
                </div>

                <div id="modal-thumbnails-container" class="flex items-center gap-2 overflow-x-auto pb-1 custom-scrollbar hidden">
                    <!-- Thumbnails populated dynamically -->
                </div>

                <div>
                    <h2 id="modal-product-title" class="text-xl font-bold text-gray-900 leading-snug">
                        Loading title...
                    </h2>
                    <div class="flex items-center justify-between mt-2">
                        <div class="flex flex-col">
                            <div class="flex items-center gap-2">
                                <span id="modal-product-price" class="text-2xl font-black text-serprima">$ 0.00</span>
                                <span id="modal-product-discount-badge" class="bg-red-100 text-red-600 text-[11px] font-bold px-1.5 py-0.5 rounded shadow-sm hidden">-0%</span>
                            </div>
                            <span id="modal-product-original-price" class="text-sm text-gray-400 line-through hidden"></span>
                        </div>
                        <div class="text-xs text-gray-500 flex items-center gap-1">
                            <i class="fa-solid fa-star text-yellow-400"></i>
                            <span id="modal-product-rating">4.8</span>
                            <span>|</span>
                            <span id="modal-product-sold">120 Terjual</span>
                        </div>
                        <div id="modal-stock-display" class="hidden mt-1 justify-end"></div>
                    </div>
                </div>

                <div id="modal-variant-container" class="space-y-2 pt-2 border-t">
                    <label class="block text-xs font-bold text-gray-700 uppercase tracking-wider">
                        <span data-i18n="select_variant">Pilih Varian / Spesifikasi</span> <span class="text-red-500">*</span>
                    </label>
                    <select id="modal-variant-select" onchange="onModalVariantChange()" class="w-full p-2.5 border rounded-xl text-sm font-medium focus:ring-2 focus:ring-serprima focus:outline-none bg-gray-50">
                        <!-- Options generated dynamically -->
                    </select>
                </div>

                <div class="space-y-2 pt-2 border-t">
                    <h4 class="text-xs font-bold text-gray-700 uppercase tracking-wider" data-i18n="desc_label">Deskripsi Produtu</h4>
                    
                    <div id="modal-desc-skeleton" class="space-y-2 animate-skeleton">
                        <div class="h-3.5 bg-gray-200 rounded w-full"></div>
                        <div class="h-3.5 bg-gray-200 rounded w-5/6"></div>
                        <div class="h-3.5 bg-gray-200 rounded w-4/6"></div>
                    </div>

                    <div id="modal-desc-text" class="text-sm text-gray-600 leading-relaxed hidden whitespace-pre-line">
                    </div>
                </div>
            </div>

            <div class="p-4 border-t bg-gray-50 flex items-center gap-3">
                <button onclick="submitWaInquiry()" id="modal-wa-btn" class="flex-1 bg-green-600 hover:bg-green-700 text-white font-bold py-2.5 rounded-xl text-center shadow transition flex items-center justify-center gap-2 text-sm cursor-pointer">
                    <i class="fa-brands fa-whatsapp text-lg"></i>
                    <span data-i18n="ask_wa">Husu via WA</span>
                </button>
                <button id="modal-add-cart-btn" class="flex-1 bg-serprima text-white font-bold py-2.5 rounded-xl shadow transition text-sm flex items-center justify-center gap-2 cursor-pointer hover:opacity-90">
                    <i class="fa-solid fa-cart-plus"></i>
                    <span data-i18n="add_cart">+ Kariñu</span>
                </button>
            </div>
        </div>
    </div>

    <!-- CART & DIRECT CHECKOUT MODAL -->
    <div id="cart-modal" class="fixed inset-0 bg-black/60 z-50 flex items-center justify-end hidden backdrop-blur-sm">
        <div class="bg-white w-full max-w-md h-full max-h-[100dvh] flex flex-col shadow-2xl transform transition-transform overflow-hidden relative">
            <!-- Modal Header -->
            <div class="p-4 border-b flex justify-between items-center bg-serprima text-white transition-colors duration-300 shrink-0 z-20">
                <h3 class="font-bold text-lg flex items-center gap-2">
                    <i class="fa-solid fa-cart-shopping"></i>
                    <span data-i18n="cart_title">Kariñu Kompra</span>
                </h3>
                <button onclick="closeCartModal()" class="text-white hover:text-gray-200 text-xl font-bold cursor-pointer">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <!-- Scrollable Content Area (Cart Items + Form) -->
            <div class="flex-1 overflow-y-auto custom-scrollbar min-h-0 relative">
                <div id="cart-items-list" class="p-4 space-y-3 min-h-[100px]">
                    <!-- Items populated dynamically -->
                </div>

                <div class="p-4 border-t bg-gray-50 space-y-3">
                    <div class="space-y-1">
                        <button onclick="getBuyerGPS()" id="gps-btn" class="w-full bg-blue-50 hover:bg-blue-100 text-blue-700 font-semibold py-2 px-3 rounded-xl border border-blue-200 text-xs flex items-center justify-center gap-2 transition cursor-pointer">
                            <i class="fa-solid fa-location-crosshairs text-blue-600"></i>
                            <span id="gps-btn-text" data-i18n="get_gps">Ambil Lokasi Saya (GPS Rute Dili)</span>
                        </button>
                        <input type="hidden" id="buyer-gps-url" value="">
                        <input type="hidden" id="buyer-lat" value="-8.556856">
                        <input type="hidden" id="buyer-lng" value="125.560314">
                    </div>

                    <div class="space-y-2 text-xs">
                        <input type="text" id="buyer-name" data-i18n-placeholder="name_placeholder" placeholder="Naran Kompletu (Nama Lengkap)" class="w-full p-2.5 border rounded-xl focus:outline-none focus:ring-1 focus:ring-serprima">
                        <textarea id="buyer-address" rows="2" data-i18n-placeholder="address_placeholder" placeholder="Enderesu Kompletu (Alamat Rumah / Dili)" class="w-full p-2.5 border rounded-xl focus:outline-none focus:ring-1 focus:ring-serprima"></textarea>
                    </div>

                    <!-- DYNAMIC PAYMENT METHOD SELECTION -->
                    <div class="space-y-1 text-xs">
                        <label class="block font-bold text-gray-700" data-i18n="pay_method_label">Métodu Pagamentu (Selu)</label>
                        <select id="checkout-payment-method" onchange="onPaymentMethodChange()" class="w-full p-2.5 border rounded-xl font-semibold bg-white focus:outline-none focus:ring-1 focus:ring-serprima">
                            <!-- Populated dynamically from shopSettings.paymentMethods -->
                        </select>
                    </div>

                    <!-- QR CODE DISPLAY CONTAINER (SCAN TO PAY) -->
                    <div id="checkout-qr-box" class="hidden bg-amber-50 border border-amber-300 rounded-2xl p-3 text-center space-y-2">
                        <span class="block text-[11px] font-extrabold text-amber-900 uppercase tracking-wide flex items-center justify-center gap-1">
                            <i class="fa-solid fa-qrcode text-amber-600 text-sm"></i>
                            <span data-i18n="scan_qr_label">Skena QR Code atu Selu (Pagamamentu)</span>
                        </span>
                        <div class="bg-white p-2 rounded-xl inline-block border shadow-inner max-w-[200px]">
                            <img id="checkout-qr-img" src="" alt="Scan QR Code Payment" class="w-44 h-44 object-contain mx-auto">
                        </div>
                        <p class="text-[10px] text-amber-800 font-medium">100% Seguru & Lais. Prosesu selu uluk antes haruka sasan.</p>
                    </div>

                    <!-- PAYMENT PROOF FILE UPLOAD -->
                    <div id="checkout-proof-box" class="hidden space-y-1 text-xs bg-slate-100 p-2.5 rounded-xl border border-slate-300">
                        <label class="block font-bold text-gray-800 flex items-center justify-between">
                            <span data-i18n="upload_proof_label">Anexa Komprovativo Pagamentu (Foto Bukti)</span>
                            <span class="text-red-500 font-black">*Wajib</span>
                        </label>
                        <input type="file" id="buyer-payment-proof" accept="image/*" class="w-full text-xs text-gray-700 bg-white border p-1.5 rounded-lg cursor-pointer">
                    </div>

                    <!-- DYNAMIC EXPEDITION SELECTION -->
                    <div class="space-y-1 text-xs">
                        <label class="block font-bold text-gray-700" data-i18n="courier_label">Hili Métodu Haruka Sasan/ Kurir</label>
                        <select id="checkout-expedition" class="w-full p-2.5 border rounded-xl font-semibold bg-white focus:outline-none focus:ring-1 focus:ring-serprima">
                            <!-- Populated dynamically from shopSettings.expeditions -->
                        </select>
                    </div>
                </div>
            </div>

            <!-- FIXED BOTTOM ACTION BAR -->
            <div class="p-4 border-t bg-white space-y-3 shadow-[0_-10px_20px_rgba(0,0,0,0.1)] z-20 shrink-0 relative">
                <div class="flex justify-between items-center font-bold text-base">
                    <span data-i18n="total_order">Total Pedidu:</span>
                    <span id="cart-total-price" class="text-serprima text-xl">$ 0.00</span>
                </div>
                <button onclick="submitOrderWA()" class="w-full bg-green-600 hover:bg-green-700 text-white font-bold py-3 rounded-xl shadow-lg transition flex items-center justify-center gap-2 text-sm cursor-pointer">
                    <i class="fa-brands fa-whatsapp text-lg"></i>
                    <span data-i18n="btn_checkout">Korsia via WhatsApp (Direct Checkout)</span>
                </button>
            </div>
        </div>
    </div>

    <!-- CLIENT ORDER TRACKING & LIVE MAP MODAL -->
    <div id="tracking-modal" class="fixed inset-0 bg-black/60 z-50 flex items-center justify-center p-4 hidden backdrop-blur-sm">
        <div class="bg-white rounded-2xl max-w-lg w-full overflow-hidden shadow-2xl flex flex-col max-h-[92vh]">
            <div class="p-4 border-b bg-serprima text-white flex justify-between items-center transition-colors duration-300">
                <h3 class="font-bold text-base flex items-center gap-2">
                    <i class="fa-solid fa-truck-fast"></i>
                    <span data-i18n="track_title">Rastreia Pedidu (Tracking Live)</span>
                </h3>
                <button onclick="closeTrackingModal()" class="text-white hover:text-gray-200 text-xl font-bold cursor-pointer">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <div class="p-5 overflow-y-auto custom-scrollbar space-y-4 flex-1">
                <div class="flex gap-2">
                    <input type="text" id="tracking-code-input" data-i18n-placeholder="track_placeholder" placeholder="Kartaun Pedidu / Kode Order (#SERP-...)" 
                        class="flex-1 p-2.5 border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-serprima uppercase font-bold">
                    <button onclick="searchOrderTracking()" class="bg-serprima hover:opacity-90 text-white font-bold px-4 py-2.5 rounded-xl text-xs shadow transition cursor-pointer">
                        <span data-i18n="search_status">Buka Status</span>
                    </button>
                </div>

                <div id="tracking-result-box" class="space-y-4 hidden">
                    <div class="bg-slate-50 p-3.5 rounded-2xl border space-y-2">
                        <div class="flex justify-between items-center text-xs">
                            <span class="text-gray-500" data-i18n="order_code_lbl">Kode Pedidu:</span>
                            <div class="flex items-center gap-2">
                                <span id="track-order-code" class="font-black text-serprima text-sm">#SERP-1001</span>
                                <button onclick="searchOrderTracking(true)" class="bg-gray-200 hover:bg-gray-300 text-gray-700 text-[10px] font-bold px-2 py-0.5 rounded-md transition flex items-center gap-1 cursor-pointer" title="Segarkan Status">
                                    <i class="fa-solid fa-arrows-rotate"></i> <span data-i18n="refresh_btn">Segarkan</span>
                                </button>
                            </div>
                        </div>
                        <div class="flex justify-between items-center text-xs">
                            <span class="text-gray-500" data-i18n="client_name_lbl">Naran Kliante:</span>
                            <span id="track-buyer-name" class="font-bold text-gray-800">Maria da Silva</span>
                        </div>
                        <div class="flex justify-between items-center text-xs">
                            <span class="text-gray-500" data-i18n="pay_method_label">Metode Pembayaran:</span>
                            <span id="track-payment" class="font-semibold text-gray-700">COD</span>
                        </div>
                        
                        <!-- WADAH TOMBOL BUKTI PEMBAYARAN KLIEN -->
                        <div id="track-proof-container" class="hidden flex justify-between items-center text-xs mt-1 pt-1 border-t border-gray-100">
                            <span class="text-gray-500">Bukti Transfer:</span>
                            <button onclick="viewTrackedPaymentProof()" class="bg-blue-100 hover:bg-blue-200 text-blue-700 px-2.5 py-1 rounded-md text-[10px] font-bold border border-blue-300 flex items-center gap-1 cursor-pointer transition">
                                <i class="fa-solid fa-image"></i> Lihat Bukti
                            </button>
                        </div>

                        <div class="flex justify-between items-center text-xs border-t pt-2 mt-1">
                            <span class="text-gray-500" data-i18n="curr_status_lbl">Status Agora:</span>
                            <span id="track-status-badge" class="bg-blue-600 text-white font-extrabold text-xs px-2.5 py-1 rounded-full shadow-sm">
                                Diproses
                            </span>
                        </div>
                    </div>

                    <div class="flex justify-between items-center text-center text-[10px] font-bold text-gray-500 pt-1">
                        <div id="step-1" class="flex-1 space-y-1 text-serprima">
                            <div class="w-7 h-7 mx-auto bg-serprima text-white rounded-full flex items-center justify-center text-xs shadow">1</div>
                            <p data-i18n="step_received">Simu</p>
                        </div>
                        <div class="w-8 h-0.5 bg-gray-200"></div>
                        <div id="step-2" class="flex-1 space-y-1">
                            <div class="w-7 h-7 mx-auto bg-gray-200 text-gray-600 rounded-full flex items-center justify-center text-xs">2</div>
                            <p data-i18n="step_process">Prosesu</p>
                        </div>
                        <div class="w-8 h-0.5 bg-gray-200"></div>
                        <div id="step-3" class="flex-1 space-y-1">
                            <div class="w-7 h-7 mx-auto bg-gray-200 text-gray-600 rounded-full flex items-center justify-center text-xs">3</div>
                            <p data-i18n="step_shipped">Envia (Dalan)</p>
                        </div>
                        <div class="w-8 h-0.5 bg-gray-200"></div>
                        <div id="step-4" class="flex-1 space-y-1">
                            <div class="w-7 h-7 mx-auto bg-gray-200 text-gray-600 rounded-full flex items-center justify-center text-xs">4</div>
                            <p data-i18n="step_arrived">To'o Ona</p>
                        </div>
                    </div>

                    <div id="track-print-btn-container" class="pt-2 flex gap-2">
                        <button onclick="printCurrentTrackedOrder('a4')" class="flex-1 bg-emerald-600 hover:bg-emerald-700 text-white font-bold py-2.5 px-3 rounded-xl shadow transition text-xs flex items-center justify-center gap-1.5 cursor-pointer">
                            <i class="fa-solid fa-print text-sm"></i>
                            <span data-i18n="print_a4">Nota A4 Kór</span>
                        </button>
                        <button onclick="printCurrentTrackedOrder('thermal')" class="flex-1 bg-gray-800 hover:bg-black text-white font-bold py-2.5 px-3 rounded-xl shadow transition text-xs flex items-center justify-center gap-1.5 cursor-pointer">
                            <i class="fa-solid fa-receipt text-sm"></i>
                            <span data-i18n="print_thermal">Termal Kasir</span>
                        </button>
                    </div>

                    <div class="space-y-1.5 pt-2">
                        <label class="block text-xs font-bold text-gray-700 flex items-center gap-1">
                            <i class="fa-solid fa-map-location-dot text-serprima"></i> <span data-i18n="live_map_route">Live Peta Rute Pengiriman (Dili)</span>
                        </label>
                        <div id="tracking-leaflet-map" class="shadow-inner border border-gray-300"></div>
                        <p class="text-[10px] text-gray-400 italic text-center" data-i18n="map_sub">Menampilkan Rute Pengiriman dari Pusat Serprima Dili ke Lokasi Pembeli</p>
                    </div>
                </div>

                <div id="tracking-empty-box" class="py-10 text-center text-gray-400 space-y-2">
                    <i class="fa-solid fa-boxes-packing text-4xl"></i>
                    <p class="text-xs" data-i18n="track_empty_prompt">Hatama Ita-nia Kode Pedidu atu haree status & rute entrega live.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- ADMIN LOGIN & DASHBOARD MODAL -->
    <div id="admin-modal" class="fixed inset-0 bg-black/60 z-50 flex items-center justify-center p-4 hidden backdrop-blur-sm">
        <div class="bg-white rounded-2xl max-w-3xl w-full overflow-hidden shadow-2xl flex flex-col max-h-[90vh]">
            
            <!-- Modal Header -->
            <div class="p-4 border-b bg-gray-900 text-white flex justify-between items-center">
                <h3 class="font-bold text-base flex items-center gap-2">
                    <i class="fa-solid fa-user-shield text-yellow-400"></i>
                    <span id="admin-modal-title" data-i18n="admin_panel_title">Painel Admin Serprima</span>
                </h3>
                <button onclick="closeAdminModal()" class="text-gray-400 hover:text-white text-xl cursor-pointer">
                    <i class="fa-solid fa-xmark"></i>
                </button>
            </div>

            <!-- ADMIN LOGIN VIEW -->
            <div id="admin-login-view" class="p-6 space-y-4">
                <div class="text-center space-y-1">
                    <i class="fa-solid fa-lock text-4xl text-serprima mb-2"></i>
                    <h4 class="font-bold text-gray-800 text-lg" data-i18n="admin_login_locked">Akses Terkunci Admin</h4>
                    <p class="text-xs text-gray-500" data-i18n="admin_login_sub">Masukkan ID dan Password untuk kelola sistem.</p>
                </div>

                <div class="space-y-3 max-w-sm mx-auto pt-2">
                    <div>
                        <label class="block text-xs font-bold text-gray-700 mb-1" data-i18n="admin_id_lbl">ID Admin</label>
                        <div class="relative">
                            <input type="password" id="admin-id-input" data-i18n-placeholder="admin_id_ph" placeholder="Masukkan ID Admin" 
                                onkeydown="handleAdminNavKey(event, 'admin-pass-input')"
                                class="w-full p-2.5 pr-10 border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-serprima">
                            <button type="button" onclick="toggleInputVisibility('admin-id-input', 'admin-id-eye-icon')" class="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-serprima transition cursor-pointer" title="Tampilkan / Sembunyikan ID Admin">
                                <i id="admin-id-eye-icon" class="fa-solid fa-eye-slash text-sm"></i>
                            </button>
                        </div>
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-700 mb-1" data-i18n="admin_pass_lbl">Password Admin</label>
                        <div class="relative">
                            <input type="password" id="admin-pass-input" placeholder="••••••••" 
                                onkeydown="handleAdminNavKey(event, 'submit-admin-login')"
                                class="w-full p-2.5 pr-10 border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-serprima">
                            <button type="button" onclick="toggleInputVisibility('admin-pass-input', 'admin-pass-eye-icon')" class="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-serprima transition cursor-pointer" title="Tampilkan / Sembunyikan Password">
                                <i id="admin-pass-eye-icon" class="fa-solid fa-eye-slash text-sm"></i>
                            </button>
                        </div>
                    </div>

                    <!-- Credential Helper Hint (Hidden) -->
                    <div class="bg-blue-50 border border-blue-200 text-blue-800 p-2 rounded-lg text-[11px] text-center font-medium hidden">
                        <i class="fa-solid fa-circle-info mr-1"></i> ID: <b class="font-bold">andredc</b> (atau admin) | Pass: <b class="font-bold" id="admin-login-hint-pass">andredc2026</b>
                    </div>
                    
                    <button id="submit-admin-login" onclick="submitAdminLogin()" class="w-full bg-serprima hover:opacity-90 text-white font-bold py-2.5 rounded-xl shadow transition text-sm cursor-pointer">
                        <span data-i18n="admin_login_btn">Login Dashboard</span>
                    </button>

                    <button type="button" onclick="toggleMasterResetView(true)" class="w-full bg-amber-50 hover:bg-amber-100 text-amber-900 border border-amber-300 font-bold py-2.5 rounded-xl transition text-xs flex items-center justify-center gap-2 cursor-pointer shadow-sm">
                        <i class="fa-solid fa-key text-amber-600"></i>
                        <span data-i18n="forgot_pass_btn">Lupa Password? (Master Reset)</span>
                    </button>
                </div>
            </div>

            <!-- MASTER RESET VIEW -->
            <div id="master-reset-view" class="p-6 space-y-4 hidden">
                <div class="text-center space-y-1">
                    <i class="fa-solid fa-key text-4xl text-yellow-500 mb-2"></i>
                    <h4 class="font-bold text-gray-800 text-lg" data-i18n="master_reset_title">Master Reset Password</h4>
                    <p class="text-xs text-gray-500" data-i18n="master_reset_sub">Masukkan Otentikasi Master ID & Password Level Dewa.</p>
                </div>

                <div class="space-y-3 max-w-sm mx-auto pt-2">
                    <div>
                        <label class="block text-xs font-bold text-gray-700 mb-1" data-i18n="master_id_lbl">ID Master</label>
                        <input type="text" id="master-id-input" placeholder="••••••••" 
                            onkeydown="handleAdminNavKey(event, 'master-pass-input')"
                            class="w-full p-2.5 border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-yellow-500">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-700 mb-1" data-i18n="master_pass_lbl">Password Master</label>
                        <input type="password" id="master-pass-input" placeholder="••••••••" 
                            onkeydown="handleAdminNavKey(event, 'new-admin-id-input')"
                            class="w-full p-2.5 border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-yellow-500">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-700 mb-1" data-i18n="new_admin_id_lbl">ID Admin Baru</label>
                        <input type="text" id="new-admin-id-input" placeholder="Masukkan ID Admin Baru" 
                            onkeydown="handleAdminNavKey(event, 'new-admin-pass-input')"
                            class="w-full p-2.5 border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-yellow-500">
                    </div>
                    <div>
                        <label class="block text-xs font-bold text-gray-700 mb-1" data-i18n="new_admin_pass_lbl">Password Admin Baru</label>
                        <input type="password" id="new-admin-pass-input" placeholder="Masukkan Password Baru" 
                            onkeydown="handleAdminNavKey(event, 'submit-master-reset')"
                            class="w-full p-2.5 border rounded-xl text-sm focus:outline-none focus:ring-2 focus:ring-yellow-500">
                    </div>

                    <button id="submit-master-reset" onclick="executeMasterReset()" class="w-full bg-yellow-500 hover:bg-yellow-600 text-gray-900 font-bold py-2.5 rounded-xl shadow transition text-sm cursor-pointer">
                        <span data-i18n="master_reset_btn">Verifikasi & Reset Password</span>
                    </button>

                    <div class="text-center pt-2">
                        <button onclick="toggleMasterResetView(false)" class="text-xs text-gray-500 hover:underline cursor-pointer">
                            <span data-i18n="back_login_btn">Kembali ke Login Admin</span>
                        </button>
                    </div>
                </div>
            </div>

            <!-- ADMIN DASHBOARD PANEL -->
            <div id="admin-dashboard-view" class="flex-1 flex flex-col hidden overflow-hidden">
                <!-- Dashboard Navigation Tabs -->
                <div class="bg-gray-100 border-b flex flex-wrap text-[11px] sm:text-xs font-bold">
                    <button onclick="switchAdminTab('products')" class="admin-tab-btn flex-auto p-2 sm:p-3 border-b-2 border-serprima text-serprima font-bold cursor-pointer transition text-center" id="tab-btn-products">
                        <i class="fa-solid fa-box mr-1"></i> <span data-i18n="admin_tab_products">Post Barang & Varian</span>
                    </button>
                    <button onclick="switchAdminTab('orders')" class="admin-tab-btn flex-auto p-2 sm:p-3 border-b-2 border-transparent text-gray-600 hover:text-serprima hover:bg-gray-200 font-bold cursor-pointer transition text-center" id="tab-btn-orders">
                        <i class="fa-solid fa-clipboard-list mr-1"></i> <span data-i18n="admin_tab_orders">Data Pedidu (Orders)</span>
                    </button>
                    <button onclick="switchAdminTab('currency')" class="admin-tab-btn flex-auto p-2 sm:p-3 border-b-2 border-transparent text-gray-600 hover:text-serprima hover:bg-gray-200 font-bold cursor-pointer transition text-center" id="tab-btn-currency">
                        <i class="fa-solid fa-coins mr-1"></i> <span data-i18n="admin_tab_currency">Kurs Mata Uang</span>
                    </button>
                    <button onclick="switchAdminTab('banner')" class="admin-tab-btn flex-auto p-2 sm:p-3 border-b-2 border-transparent text-gray-600 hover:text-serprima hover:bg-gray-200 font-bold cursor-pointer transition text-center" id="tab-btn-banner">
                        <i class="fa-solid fa-images mr-1"></i> <span data-i18n="admin_tab_banner">Atur Banner Slider</span>
                    </button>
                    <button onclick="switchAdminTab('social')" class="admin-tab-btn flex-auto p-2 sm:p-3 border-b-2 border-transparent text-gray-600 hover:text-serprima hover:bg-gray-200 font-bold cursor-pointer transition text-center" id="tab-btn-social">
                        <i class="fa-solid fa-sliders mr-1"></i> <span data-i18n="admin_tab_social">Logo, Brand, Pembayaran & Kurir</span>
                    </button>
                </div>

                <!-- Tab 1: Product & Variant Management -->
                <div id="tab-content-products" class="p-5 overflow-y-auto custom-scrollbar space-y-4 flex-1">
                    <div class="flex flex-wrap justify-between items-center gap-2 border-b pb-3">
                        <h4 class="font-bold text-sm text-gray-800 flex items-center gap-2">
                            <i class="fa-solid fa-boxes-stacked text-serprima"></i>
                            <span data-i18n="admin_prod_list_title">Daftar Produk Aktif (Atur Urutan & Edit)</span>
                        </h4>
                        <button onclick="openAddProductForm()" class="bg-serprima hover:opacity-90 text-white font-bold py-2 px-4 rounded-xl text-xs shadow flex items-center gap-1.5 transition cursor-pointer">
                            <i class="fa-solid fa-plus text-xs"></i>
                            <span data-i18n="admin_prod_add_btn">Tambah Produk Baru</span>
                        </button>
                    </div>

                    <!-- KOTAK PENCARIAN PRODUK PINTAR ADMIN -->
                    <div class="flex flex-col sm:flex-row items-center justify-between gap-2 bg-slate-100 p-2.5 rounded-xl border border-slate-200">
                        <div class="relative flex-1 w-full">
                            <input type="text" id="admin-product-search-input" onkeyup="filterAdminProducts()" data-i18n-placeholder="admin_p_search_ph" placeholder="Cari produk pintar (Nama, Kategori, Varian, ID, Harga)..." class="w-full pl-9 pr-8 py-2 text-xs border rounded-lg focus:outline-none focus:ring-2 focus:ring-serprima font-medium bg-white">
                            <i class="fa-solid fa-magnifying-glass absolute left-3 top-1/2 -translate-y-1/2 text-gray-400 text-xs"></i>
                            <button type="button" onclick="clearAdminProductSearch()" id="admin-search-clear-btn" class="absolute right-2.5 top-1/2 -translate-y-1/2 text-gray-400 hover:text-red-500 text-xs font-bold hidden">
                                <i class="fa-solid fa-xmark"></i>
                            </button>
                        </div>
                        <div id="admin-search-count-badge" class="text-[11px] font-bold text-slate-600 bg-white px-3 py-1.5 rounded-lg border shadow-sm shrink-0 flex items-center gap-1.5 w-full sm:w-auto justify-between sm:justify-start">
                            <span class="flex items-center gap-1.5">
                                <i class="fa-solid fa-filter text-serprima text-xs"></i>
                                <span data-i18n="admin_p_search_count">Ditemukan:</span>
                            </span>
                            <span id="admin-search-count-num" class="text-serprima font-black">0</span>
                        </div>
                    </div>

                    <div id="admin-product-form-card" class="hidden bg-slate-50 border rounded-2xl p-4 shadow-sm space-y-4 transition-all duration-300">
                        <div class="flex justify-between items-center border-b pb-2">
                            <h4 id="admin-form-title" class="font-bold text-sm text-gray-800 flex items-center gap-2">
                                <i class="fa-solid fa-pen-to-square text-serprima"></i>
                                <span data-i18n="admin_form_title_add">Tambah / Post Produk Baru</span>
                            </h4>
                            <button onclick="cancelEditProduct()" class="text-gray-400 hover:text-red-600 text-sm font-bold p-1 cursor-pointer" title="Tutup Form">
                                <i class="fa-solid fa-xmark text-base"></i>
                            </button>
                        </div>
                        
                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3 text-xs">
                            <div class="sm:col-span-2">
                                <label class="block font-semibold mb-1" data-i18n="admin_p_title_lbl">Nama Produk</label>
                                <input type="text" id="admin-p-title" data-i18n-placeholder="admin_p_title_ph" placeholder="Contoh: Sepatu Sneaker Pro" class="w-full p-2 border rounded-lg">
                            </div>
                            <div>
                                <label class="block font-semibold mb-1" data-i18n="admin_p_price_lbl">Harga Jual (Diskon) Aktual</label>
                                <input type="number" id="admin-p-price" data-i18n-placeholder="admin_p_price_ph" placeholder="Contoh: 15 (untuk $15)" class="w-full p-2 border rounded-lg">
                            </div>
                            <div>
                                <label class="block font-semibold mb-1 text-gray-500" data-i18n="admin_p_orig_lbl">Harga Asli (Harga Coret) - Opsional</label>
                                <input type="number" id="admin-p-original-price" data-i18n-placeholder="admin_p_orig_ph" placeholder="Contoh: 20 (Biarkan kosong jika tidak ada diskon)" class="w-full p-2 border rounded-lg bg-gray-50">
                            </div>
                            <div class="sm:col-span-2">
                                <label class="block font-semibold mb-1" data-i18n="admin_p_cat_lbl">Kategori</label>
                                <select id="admin-p-category" class="w-full p-2 border rounded-lg">
                                    <!-- Options generated dynamically -->
                                </select>
                            </div>
                            <div class="sm:col-span-2 grid grid-cols-2 sm:grid-cols-4 gap-3 bg-indigo-50 p-3 rounded-xl border border-indigo-100">
                                <div>
                                    <label class="block font-bold mb-1 text-indigo-900 text-[11px] uppercase tracking-wider" data-i18n="admin_p_badge_lbl">Label Kustom (Badge)</label>
                                    <input type="text" id="admin-p-badge" data-i18n-placeholder="admin_p_badge_ph" placeholder="Cth: Promo / Terlaris" class="w-full p-2 border rounded-lg text-xs focus:ring-1 focus:ring-indigo-400">
                                </div>
                                <div>
                                    <label class="block font-bold mb-1 text-indigo-900 text-[11px] uppercase tracking-wider" data-i18n="admin_p_stock_lbl">Sisa Stok</label>
                                    <input type="number" id="admin-p-stock" data-i18n-placeholder="admin_p_stock_ph" placeholder="Cth: 5 (Isi 0 = Habis)" class="w-full p-2 border rounded-lg text-xs focus:ring-1 focus:ring-indigo-400">
                                </div>
                                <div>
                                    <label class="block font-bold mb-1 text-indigo-900 text-[11px] uppercase tracking-wider" data-i18n="admin_p_rating_lbl">Bintang (Rating)</label>
                                    <input type="number" id="admin-p-rating" step="0.1" data-i18n-placeholder="admin_p_rating_ph" placeholder="Cth: 5.0" class="w-full p-2 border rounded-lg text-xs focus:ring-1 focus:ring-indigo-400">
                                </div>
                                <div>
                                    <label class="block font-bold mb-1 text-indigo-900 text-[11px] uppercase tracking-wider" data-i18n="admin_p_sold_lbl">Angka Terjual</label>
                                    <input type="number" id="admin-p-sold" data-i18n-placeholder="admin_p_sold_ph" placeholder="Cth: 150" class="w-full p-2 border rounded-lg text-xs focus:ring-1 focus:ring-indigo-400">
                                </div>
                            </div>

                            <div class="sm:col-span-2 bg-white p-3 rounded-xl border space-y-2">
                                <div class="flex justify-between items-center border-b pb-1">
                                    <label class="block font-bold text-gray-700" data-i18n="admin_p_main_imgs_lbl">Foto Utama Produk (Bisa Tambah Banyak)</label>
                                    <span class="text-[11px] text-gray-500" data-i18n="admin_p_main_imgs_sub">URL atau Upload File Perangkat</span>
                                </div>
                                <div id="admin-main-images-list" class="space-y-2"></div>
                                <div class="flex flex-wrap gap-2 pt-1">
                                    <button type="button" onclick="addAdminMainImageRow()" class="bg-blue-50 hover:bg-blue-100 text-blue-700 font-bold text-xs py-1.5 px-3 rounded-lg border border-blue-200 flex items-center gap-1 transition cursor-pointer">
                                        <i class="fa-solid fa-plus"></i> <span data-i18n="admin_p_add_url_btn">Tambah URL Foto</span>
                                    </button>
                                    <label class="bg-gray-200 hover:bg-gray-300 text-gray-800 font-bold text-xs py-1.5 px-3 rounded-lg cursor-pointer flex items-center gap-1 shadow-sm transition">
                                        <i class="fa-solid fa-upload"></i> <span data-i18n="admin_p_upload_btn">Upload Foto</span>
                                        <input type="file" accept="image/*" multiple onchange="handleMultipleMainFileUpload(event)" class="hidden">
                                    </label>
                                </div>
                            </div>

                            <div class="sm:col-span-2 bg-white p-3 rounded-xl border space-y-3">
                                <div class="flex justify-between items-center border-b pb-2">
                                    <div>
                                        <label class="block font-bold text-gray-700" data-i18n="admin_p_variants_lbl">Sub-Varian / Spesifikasi Produk</label>
                                        <span class="text-[11px] text-gray-500" data-i18n="admin_p_variants_sub">Tambahkan varian beserta foto khusus dan harga berbeda</span>
                                    </div>
                                    <button type="button" onclick="addAdminVariantRow()" class="bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold py-1 px-3 rounded-lg shadow flex items-center gap-1 cursor-pointer">
                                        <i class="fa-solid fa-plus"></i> <span data-i18n="admin_p_add_variant_btn">Tambah Varian</span>
                                    </button>
                                </div>

                                <div id="admin-variants-container" class="space-y-2"></div>
                            </div>

                            <div class="sm:col-span-2">
                                <label class="block font-semibold mb-1" data-i18n="admin_p_desc_lbl">Deskripsi Produk (Bebas Panjang - Auto Translate)</label>
                                <textarea id="admin-p-desc" rows="3" data-i18n-placeholder="admin_p_desc_ph" placeholder="Tuliskan deskripsi lengkap produk..." class="w-full p-2 border rounded-lg"></textarea>
                            </div>
                        </div>

                        <div class="flex items-center gap-2 mt-2 pt-2 border-t">
                            <button id="admin-save-p-btn" onclick="saveNewProduct()" class="bg-serprima hover:opacity-90 text-white font-bold py-2.5 px-5 rounded-xl text-xs shadow flex items-center gap-2 cursor-pointer">
                                <i class="fa-solid fa-floppy-disk"></i>
                                <span data-i18n="admin_p_save_btn">Simpan Produk</span>
                            </button>
                            <button id="admin-cancel-edit-btn" onclick="cancelEditProduct()" class="bg-gray-500 hover:bg-gray-600 text-white font-bold py-2.5 px-4 rounded-xl text-xs shadow flex items-center gap-1 cursor-pointer">
                                <i class="fa-solid fa-xmark"></i> <span data-i18n="admin_p_cancel_btn">Batal / Tutup</span>
                            </button>
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-xs text-left border rounded-xl overflow-hidden shadow-sm">
                            <thead class="bg-gray-100 uppercase text-gray-700">
                                <tr>
                                    <th class="p-2 border" data-i18n="admin_order_col_code">Kode Order</th>
                                    <th class="p-2 border" data-i18n="admin_order_col_buyer">Pembeli & Waktu</th>
                                    <th class="p-2 border" data-i18n="admin_order_col_method">Metode & Ekspedisi</th>
                                    <th class="p-2 border" data-i18n="admin_order_col_total">Total</th>
                                    <th class="p-2 border" data-i18n="admin_order_col_status">Status</th>
                                    <th class="p-2 border min-w-[120px]" data-i18n="admin_order_col_update">Ubah Status</th>
                                    <th class="p-2 border text-center" data-i18n="admin_order_col_action">Aksi / Cetak</th>
                                </tr>
                            </thead>
                            <tbody id="admin-product-list-body"></tbody>
                        </table>
                    </div>
                </div>

                <!-- Tab 2: Orders Management -->
                <div id="tab-content-orders" class="p-5 overflow-y-auto custom-scrollbar space-y-4 flex-1 hidden">
                    <div class="flex flex-col gap-3 border-b pb-3">
                        <div class="flex justify-between items-center">
                            <h4 class="font-bold text-sm text-gray-800" data-i18n="admin_orders_title">Daftar Pesanan Masuk & Laporan Jualan</h4>
                            <div class="flex gap-2">
                                <button onclick="printSalesReport()" class="bg-indigo-600 hover:bg-indigo-700 text-white font-bold py-1.5 px-3 rounded-lg text-xs shadow flex items-center gap-1.5 transition cursor-pointer" title="Cetak Rekap Penjualan">
                                    <i class="fa-solid fa-print"></i> <span class="hidden sm:inline" data-i18n="admin_btn_print_report">Cetak Laporan</span>
                                </button>
                                <button onclick="loadAdminOrders()" class="text-xs text-serprima font-semibold hover:underline flex items-center gap-1 cursor-pointer">
                                    <i class="fa-solid fa-arrows-rotate"></i> <span data-i18n="refresh_btn">Refresh</span>
                                </button>
                            </div>
                        </div>

                        <!-- KOTAK PENCARIAN PESANAN PINTAR ADMIN (DESAIN PERSIS SESUAI FOTO) -->
                        <div class="flex flex-col sm:flex-row items-center justify-between gap-2 bg-slate-100 p-2.5 rounded-xl border border-slate-200">
                            <div class="relative flex-1 w-full">
                                <input type="text" id="admin-order-search-input" onkeyup="filterAdminOrders()" data-i18n-placeholder="admin_o_search_ph" placeholder="Cari pesanan pintar (Kode #SERP, Nama Klien, Alamat, Status, Metode, Barang)..." class="w-full pl-9 pr-8 py-2 text-xs border rounded-lg focus:outline-none focus:ring-2 focus:ring-serprima font-medium bg-white">
                                <i class="fa-solid fa-magnifying-glass absolute left-3 top-1/2 -translate-y-1/2 text-gray-400 text-xs"></i>
                                <button type="button" onclick="clearAdminOrderSearch()" id="admin-order-search-clear-btn" class="absolute right-2.5 top-1/2 -translate-y-1/2 text-gray-400 hover:text-red-500 text-xs font-bold hidden">
                                    <i class="fa-solid fa-xmark"></i>
                                </button>
                            </div>
                            <div id="admin-order-search-count-badge" class="text-[11px] font-bold text-slate-600 bg-white px-3 py-1.5 rounded-lg border shadow-sm shrink-0 flex items-center gap-1.5 w-full sm:w-auto justify-between sm:justify-start">
                                <span class="flex items-center gap-1.5">
                                    <i class="fa-solid fa-filter text-serprima text-xs"></i>
                                    <span data-i18n="admin_o_search_count">Ditemukan:</span>
                                </span>
                                <span id="admin-order-search-count-num" class="text-serprima font-black">0</span>
                            </div>
                        </div>

                        <div class="flex items-center gap-2 overflow-x-auto pb-1 custom-scrollbar text-xs font-semibold">
                            <span class="text-gray-500 mr-1 whitespace-nowrap" data-i18n="admin_filter_label">Filter:</span>
                            <button onclick="applyOrderFilter('all')" id="filter-btn-all" class="order-filter-btn px-3 py-1 rounded-full bg-serprima text-white transition whitespace-nowrap cursor-pointer shadow-sm" data-i18n="admin_filter_all">Semua</button>
                            <button onclick="applyOrderFilter('today')" id="filter-btn-today" class="order-filter-btn px-3 py-1 rounded-full bg-gray-200 text-gray-700 hover:bg-gray-300 transition whitespace-nowrap cursor-pointer" data-i18n="admin_filter_today">Hari Ini</button>
                            <button onclick="applyOrderFilter('week')" id="filter-btn-week" class="order-filter-btn px-3 py-1 rounded-full bg-gray-200 text-gray-700 hover:bg-gray-300 transition whitespace-nowrap cursor-pointer" data-i18n="admin_filter_week">Minggu Ini</button>
                            <button onclick="applyOrderFilter('month')" id="filter-btn-month" class="order-filter-btn px-3 py-1 rounded-full bg-gray-200 text-gray-700 hover:bg-gray-300 transition whitespace-nowrap cursor-pointer" data-i18n="admin_filter_month">Bulan Ini</button>
                            <button onclick="applyOrderFilter('year')" id="filter-btn-year" class="order-filter-btn px-3 py-1 rounded-full bg-gray-200 text-gray-700 hover:bg-gray-300 transition whitespace-nowrap cursor-pointer" data-i18n="admin_filter_year">Tahun Ini</button>
                            <button onclick="applyOrderFilter('custom')" id="filter-btn-custom" class="order-filter-btn px-3 py-1 rounded-full bg-gray-200 text-gray-700 hover:bg-gray-300 transition whitespace-nowrap cursor-pointer flex items-center gap-1"><i class="fa-solid fa-calendar-days text-amber-500"></i> <span data-i18n="admin_filter_custom">Pilih Kalender</span></button>
                        </div>

                        <!-- KOTAK PEMILIH RENTANG TANGGAL KALENDER KUSTOM -->
                        <div id="custom-date-range-box" class="hidden bg-slate-100 p-2.5 rounded-xl border border-slate-200 flex flex-wrap items-center gap-2 text-xs">
                            <div class="flex items-center gap-1.5 flex-1 min-w-[140px]">
                                <label class="font-bold text-gray-700 whitespace-nowrap" data-i18n="admin_date_from">Dari Tanggal:</label>
                                <input type="date" id="admin-date-from" onchange="renderAdminOrdersTable()" class="p-1.5 border rounded-lg bg-white font-semibold text-xs focus:ring-1 focus:ring-serprima focus:outline-none w-full">
                            </div>
                            <div class="flex items-center gap-1.5 flex-1 min-w-[140px]">
                                <label class="font-bold text-gray-700 whitespace-nowrap" data-i18n="admin_date_to">Sampai Tanggal:</label>
                                <input type="date" id="admin-date-to" onchange="renderAdminOrdersTable()" class="p-1.5 border rounded-lg bg-white font-semibold text-xs focus:ring-1 focus:ring-serprima focus:outline-none w-full">
                            </div>
                            <button type="button" onclick="renderAdminOrdersTable()" class="bg-serprima hover:opacity-90 text-white font-bold px-3 py-1.5 rounded-lg transition shadow-sm cursor-pointer whitespace-nowrap">
                                <i class="fa-solid fa-filter mr-1"></i> <span data-i18n="admin_btn_apply_date">Terapkan Tanggal</span>
                            </button>
                        </div>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-xs text-left border rounded-xl overflow-hidden shadow-sm">
                            <thead class="bg-gray-100 uppercase text-gray-700">
                                <tr>
                                    <th class="p-2 border" data-i18n="admin_order_col_code">Kode Order</th>
                                    <th class="p-2 border" data-i18n="admin_order_col_buyer">Pembeli & Waktu</th>
                                    <th class="p-2 border" data-i18n="admin_order_col_method">Metode & Ekspedisi</th>
                                    <th class="p-2 border" data-i18n="admin_order_col_total">Total</th>
                                    <th class="p-2 border" data-i18n="admin_order_col_status">Status</th>
                                    <th class="p-2 border min-w-[120px]" data-i18n="admin_order_col_update">Ubah Status</th>
                                    <th class="p-2 border text-center" data-i18n="admin_order_col_action">Aksi / Cetak</th>
                                </tr>
                            </thead>
                            <tbody id="admin-orders-list-body"></tbody>
                        </table>
                    </div>
                </div>

                <!-- Tab 3: Currency Settings -->
                <div id="tab-content-currency" class="p-5 overflow-y-auto custom-scrollbar space-y-4 flex-1 hidden">
                    <h4 class="font-bold text-sm text-gray-800 border-b pb-2" data-i18n="admin_curr_title">Pengaturan Kurs & Mata Uang Display</h4>
                    <div class="space-y-3 text-xs max-w-sm">
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_curr_active">Mata Uang Aktif di App</label>
                            <select id="admin-currency-select" class="w-full p-2.5 border rounded-xl font-bold">
                                <option value="USD" selected>Dolar AS (USD - $)</option>
                                <option value="IDR">Rupiah (IDR - Rp)</option>
                            </select>
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_curr_rate">Nilai Kurs (1 USD = berapa IDR?)</label>
                            <input type="number" id="admin-exchange-rate" value="15500" class="w-full p-2.5 border rounded-xl font-bold">
                        </div>
                        <button onclick="saveCurrencySettings()" class="bg-blue-600 hover:bg-blue-700 text-white font-bold py-2.5 px-4 rounded-xl text-xs shadow cursor-pointer">
                            <span data-i18n="admin_curr_btn">Terapkan Harga Global</span>
                        </button>
                    </div>
                </div>

                <!-- Tab 4: Multi-Image Banner Slider Settings -->
                <div id="tab-content-banner" class="p-5 overflow-y-auto custom-scrollbar space-y-4 flex-1 hidden">
                    <h4 class="font-bold text-sm text-gray-800 border-b pb-2" data-i18n="admin_banner_title">Atur Promo Banner Slider (Bebas Tambah Banyak Gambar)</h4>
                    <div class="space-y-3 text-xs">
                        <div class="grid grid-cols-1 sm:grid-cols-3 gap-3">
                            <div>
                                <label class="block font-semibold mb-1" data-i18n="admin_banner_tag_lbl">Tag Promo Header</label>
                                <input type="text" id="admin-banner-tag" value="PROMO LORON NE'E NIAN" class="w-full p-2 border rounded-lg">
                            </div>
                            <div>
                                <label class="block font-semibold mb-1" data-i18n="admin_banner_title_lbl">Judul Banner</label>
                                <input type="text" id="admin-banner-title" value="Sosa Fasil, Lais no Seguru 100%" class="w-full p-2 border rounded-lg">
                            </div>
                            <div>
                                <label class="block font-semibold mb-1" data-i18n="admin_banner_sub_lbl">Sub-judul Banner</label>
                                <input type="text" id="admin-banner-sub" value="Produtu kualidade aas, auténtiku no kualidade aas" class="w-full p-2 border rounded-lg">
                            </div>
                        </div>

                        <div class="bg-gray-50 p-3 rounded-xl border space-y-3">
                            <div class="flex justify-between items-center border-b pb-2">
                                <div>
                                    <label class="block font-bold text-gray-700" data-i18n="admin_banner_list_lbl">Daftar Foto Banner Slider (Auto-Slide)</label>
                                    <span class="text-[11px] text-gray-500" data-i18n="admin_banner_list_sub">Paste URL gambar banner di sini atau upload dari HP/Laptop</span>
                                </div>
                                <div class="flex items-center gap-1">
                                    <button type="button" onclick="addAdminBannerImageRow()" class="bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold py-1 px-3 rounded-lg shadow flex items-center gap-1 cursor-pointer">
                                        <i class="fa-solid fa-plus"></i> <span data-i18n="admin_p_add_url_btn">Tambah URL Foto</span>
                                    </button>
                                    <label class="bg-gray-200 hover:bg-gray-300 text-gray-800 font-bold text-xs py-1 px-3 rounded-lg cursor-pointer flex items-center gap-1 shadow-sm transition">
                                        <i class="fa-solid fa-upload"></i> <span data-i18n="admin_p_upload_btn">Upload Foto</span>
                                        <input type="file" accept="image/*" multiple onchange="handleMultipleBannerFileUpload(event)" class="hidden">
                                    </label>
                                </div>
                            </div>

                            <div id="admin-banner-images-list" class="space-y-2"></div>
                        </div>

                        <button onclick="saveBannerSettings()" class="bg-serprima hover:opacity-90 text-white font-bold py-2.5 px-5 rounded-xl text-xs shadow cursor-pointer">
                            <span data-i18n="admin_banner_save_btn">Simpan Banner Slider ke Database</span>
                        </button>
                    </div>
                </div>

                <!-- Tab 5: Logo, Brand, Theme Color, Payment Methods with QR Code & Courier Settings -->
                <div id="tab-content-social" class="p-5 overflow-y-auto custom-scrollbar space-y-4 flex-1 hidden">
                    <h4 class="font-bold text-sm text-gray-800 border-b pb-2" data-i18n="admin_social_header">Pengaturan Logo, Brand, Tema Warna, Metode Pembayaran (dengan QR Code) & Kurir</h4>
                    <div class="space-y-4 text-xs">
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_brand_name">Nama Toko / Loja (Tampil di Header & Nota)</label>
                            <input type="text" id="admin-brand-name" value="Serprima Online Shop" class="w-full p-2 border rounded-lg font-bold">
                        </div>

                        <!-- Dynamic Payment Methods Builder with QR Code Support -->
                        <div class="bg-slate-50 p-3 rounded-xl border space-y-2">
                            <div class="flex justify-between items-center border-b pb-1">
                                <div>
                                    <label class="block font-bold text-gray-800" data-i18n="admin_social_pay_title">Métodu Pagamentu(Selu) & QR Code Scan Payment</label>
                                    <span class="text-[11px] text-gray-500" data-i18n="admin_social_pay_sub">Tambah nama bank/metode beserta Link Gambar / Upload QR Code Scan Pembayaran</span>
                                </div>
                                <button type="button" onclick="addAdminPaymentMethodRow()" class="bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold py-1 px-3 rounded-lg shadow flex items-center gap-1 cursor-pointer">
                                    <i class="fa-solid fa-plus"></i> <span data-i18n="admin_social_pay_add_btn">Tambah Metode & QR</span>
                                </button>
                            </div>
                            <div id="admin-payment-methods-list" class="space-y-3 pt-1">
                                <!-- Dynamic payment method & QR rows rendered here -->
                            </div>
                        </div>

                        <!-- Dynamic Expeditions / Couriers Builder -->
                        <div class="bg-slate-50 p-3 rounded-xl border space-y-2">
                            <div class="flex justify-between items-center border-b pb-1">
                                <div>
                                    <label class="block font-bold text-gray-800" data-i18n="admin_social_exp_title">Pilihan Ekspedisi / Kurir Pengiriman</label>
                                    <span class="text-[11px] text-gray-500" data-i18n="admin_social_exp_sub">Tambah, edit atau hapus pilihan kurir yang dapat dipilih pembeli</span>
                                </div>
                                <button type="button" onclick="addAdminExpeditionRow()" class="bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold py-1 px-3 rounded-lg shadow flex items-center gap-1 cursor-pointer">
                                    <i class="fa-solid fa-plus"></i> <span data-i18n="admin_social_exp_add_btn">+ Tambah Kurir</span>
                                </button>
                            </div>
                            <div id="admin-expeditions-list" class="space-y-2">
                                <!-- Dynamic expedition rows -->
                            </div>
                        </div>

                        <!-- Dynamic Categories Builder -->
                        <div class="bg-slate-50 p-3 rounded-xl border space-y-2">
                            <div class="flex justify-between items-center border-b pb-1">
                                <div>
                                    <label class="block font-bold text-gray-800" data-i18n="admin_cat_title">Kategori Produk (Tambah & Atur Urutan)</label>
                                    <span class="text-[11px] text-gray-500" data-i18n="admin_cat_sub">Ubah, tambah, atau atur urutan kategori produk yang tampil.</span>
                                </div>
                                <button type="button" onclick="addAdminCategoryRow()" class="bg-blue-600 hover:bg-blue-700 text-white text-xs font-bold py-1 px-3 rounded-lg shadow flex items-center gap-1 cursor-pointer">
                                    <i class="fa-solid fa-plus"></i> <span data-i18n="admin_cat_add_btn">Tambah Kategori</span>
                                </button>
                            </div>
                            <div id="admin-categories-list" class="space-y-2">
                                <!-- Dynamic category rows rendered here -->
                            </div>
                        </div>

                        <!-- Theme Color Picker & Presets -->
                        <div class="bg-gray-50 p-3 rounded-xl border space-y-2">
                            <label class="block font-bold text-gray-700" data-i18n="admin_social_theme_title">Warna Tema Utama Sistem (Berubah Real-Time untuk Kliante & Admin)</label>
                            <div class="flex items-center gap-3">
                                <input type="color" id="admin-theme-color-input" value="#e53e3e" oninput="previewAdminThemeColor(this.value)" onchange="previewAdminThemeColor(this.value)" class="w-10 h-10 rounded-lg cursor-pointer border p-0.5 shadow-sm">
                                <span id="admin-theme-color-hex" class="font-bold text-xs uppercase text-gray-700">#E53E3E</span>
                            </div>
                            <div class="pt-1">
                                <span class="block text-[11px] text-gray-500 mb-1.5 font-medium" data-i18n="admin_social_theme_preset">Pilihan Preset Warna Cepat:</span>
                                <div class="flex flex-wrap gap-2">
                                    <button type="button" onclick="setAdminThemeColorPreset('#e53e3e')" class="w-7 h-7 rounded-full bg-[#e53e3e] border-2 border-white shadow hover:scale-110 transition cursor-pointer" title="Serprima Red (Default)"></button>
                                    <button type="button" onclick="setAdminThemeColorPreset('#2563eb')" class="w-7 h-7 rounded-full bg-[#2563eb] border-2 border-white shadow hover:scale-110 transition cursor-pointer" title="Royal Blue"></button>
                                    <button type="button" onclick="setAdminThemeColorPreset('#059669')" class="w-7 h-7 rounded-full bg-[#059669] border-2 border-white shadow hover:scale-110 transition cursor-pointer" title="Emerald Green"></button>
                                    <button type="button" onclick="setAdminThemeColorPreset('#7c3aed')" class="w-7 h-7 rounded-full bg-[#7c3aed] border-2 border-white shadow hover:scale-110 transition cursor-pointer" title="Purple"></button>
                                    <button type="button" onclick="setAdminThemeColorPreset('#d97706')" class="w-7 h-7 rounded-full bg-[#d97706] border-2 border-white shadow hover:scale-110 transition cursor-pointer" title="Amber Orange"></button>
                                    <button type="button" onclick="setAdminThemeColorPreset('#1e293b')" class="w-7 h-7 rounded-full bg-[#1e293b] border-2 border-white shadow hover:scale-110 transition cursor-pointer" title="Dark Slate"></button>
                                </div>
                            </div>
                        </div>

                        <!-- Logo Options -->
                        <div class="bg-gray-50 p-3 rounded-xl border space-y-2">
                            <label class="block font-bold text-gray-700" data-i18n="admin_social_logo_title">Logo Gambar Loja (Tampil di Header Website & Nota)</label>
                            <div class="flex items-center gap-2">
                                <input type="text" id="admin-brand-logo-url" data-i18n-placeholder="admin_social_logo_ph" placeholder="https://... (URL Logo Gambar)" oninput="previewBrandLogoAdmin(this.value)" class="flex-1 p-2 border rounded-lg font-semibold text-xs">
                                <label class="bg-blue-600 hover:bg-blue-700 text-white font-bold text-xs py-2 px-3 rounded-lg cursor-pointer flex items-center gap-1 shadow-sm transition whitespace-nowrap">
                                    <i class="fa-solid fa-upload"></i> <span data-i18n="admin_social_logo_upload_btn">Upload Logo</span>
                                    <input type="file" accept="image/*" onchange="handleBrandLogoUpload(event)" class="hidden">
                                </label>
                            </div>
                            <div id="admin-logo-preview-box" class="pt-1 flex items-center gap-2 text-gray-500 text-[11px]"></div>
                        </div>

                        <!-- Optimasi Resolusi & Kualitas Gambar -->
                        <div class="bg-gray-50 p-3 rounded-xl border space-y-2">
                            <div class="flex justify-between items-center border-b pb-1">
                                <div>
                                    <label class="block font-bold text-gray-800" data-i18n="admin_social_compress_title">Kualitas & Resolusi Gambar Upload (Optimasi Loading Sistem)</label>
                                    <span class="text-[11px] text-gray-500 block mt-0.5" data-i18n="admin_social_compress_sub">Sistem akan mengompres otomatis gambar produk, varian, dan banner yang Anda upload.</span>
                                </div>
                            </div>
                            <select id="admin-image-compression" class="w-full p-2 border rounded-lg font-semibold bg-white focus:outline-none focus:ring-1 focus:ring-serprima text-xs">
                                <option value="low" data-i18n="admin_comp_low">Kecil (Resolusi Rendah - Sangat Cepat, Hemat Database)</option>
                                <option value="medium" selected data-i18n="admin_comp_med">Sedang (Resolusi Menengah - Seimbang Kualitas & Loading)</option>
                                <option value="high" data-i18n="admin_comp_high">Penuh (Resolusi Asli - Detail Tinggi)</option>
                            </select>
                        </div>

                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_copy_lbl">Teks Copyright Footer & Badan Hukum</label>
                            <input type="text" id="admin-footer-copy-text" value="@Serprima Unipessoal,Lda" class="w-full p-2 border rounded-lg font-semibold">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_crafted_lbl">Teks System Crafted (Kredit Developer)</label>
                            <input type="text" id="admin-footer-crafted-text" value="System Crafted by DigitalNetCare @copyright" class="w-full p-2 border rounded-lg font-semibold">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_wa_lbl">Link WhatsApp</label>
                            <input type="text" id="admin-social-wa" value="https://wa.me/67074026697" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_fb_lbl">Link Facebook</label>
                            <input type="text" id="admin-social-fb" value="#" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_ig_lbl">Link Instagram</label>
                            <input type="text" id="admin-social-ig" value="#" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_yt_lbl">Link YouTube</label>
                            <input type="text" id="admin-social-yt" value="#" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_tiktok_lbl">Link TikTok</label>
                            <input type="text" id="admin-social-tiktok" value="#" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_web_lbl">Link Website (URL)</label>
                            <input type="text" id="admin-social-web" value="#" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_email_lbl">Email Kontak (mailto:)</label>
                            <input type="text" id="admin-social-email" value="mailto:info@serprima.com" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_phone_lbl">No. Telepon Kontak (tel:)</label>
                            <input type="text" id="admin-social-phone" value="tel:+67074026697" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_map_lbl">Link Lokasi Peta (Google Maps)</label>
                            <input type="text" id="admin-social-map" value="https://maps.google.com/?q=Dili+Timor-Leste" class="w-full p-2 border rounded-lg">
                        </div>
                        <div>
                            <label class="block font-semibold mb-1" data-i18n="admin_social_gdrive_lbl">Link Google Drive (File / Katalog PDF)</label>
                            <input type="text" id="admin-social-gdrive" value="#" class="w-full p-2 border rounded-lg">
                        </div>
                        <button onclick="saveSocialSettings()" class="bg-serprima hover:opacity-90 text-white font-bold py-2.5 px-5 rounded-xl text-xs shadow cursor-pointer">
                            <span data-i18n="admin_social_save_btn">Simpan Brand, Pembayaran, QR Code, Kurir & Sosmed</span>
                        </button>
                    </div>
                </div>

                <!-- Dashboard Footer -->
                <div class="p-3 border-t bg-gray-100 flex justify-between items-center text-xs">
                    <span class="text-gray-500 flex items-center gap-1">
                        <span data-i18n="admin_logged_in_as">Logged in as:</span> 
                        <b id="admin-logged-in-label" class="text-gray-800 font-bold">••••••</b>
                        <button type="button" onclick="toggleAdminNameVisibility()" class="p-1 focus:outline-none" title="Tampilkan / Sembunyikan ID Admin">
                            <i id="admin-name-eye-icon" class="fa-solid fa-eye-slash text-gray-400 hover:text-serprima transition cursor-pointer"></i>
                        </button>
                    </span>
                    <button onclick="logoutAdmin()" class="bg-gray-700 hover:bg-gray-800 text-white font-bold py-1.5 px-3 rounded-lg cursor-pointer">
                        <span data-i18n="admin_logout_btn">Logout</span>
                    </button>
                </div>
            </div>

        </div>
    </div>

    <!-- JAVASCRIPT APPLICATION CORE ENGINE -->
    <script>
        const supabaseUrl = 'https://api.serprima.store';
        const supabaseKey = 'dokploy-anon-key';
        let supabaseClient;
        let isCanvasPreview = false;

        // Fail-safe & Dummy Mode Check
        if (supabaseUrl.includes('GANTI-DENGAN')) {
            isCanvasPreview = true;
            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    title: 'Mode Uji Coba Canvas',
                    text: 'Aplikasi menampilkan Data Dummy. Masukkan URL dan Anon Key Supabase untuk fungsionalitas penuh.',
                    icon: 'info',
                    toast: true,
                    position: 'top-end',
                    showConfirmButton: false,
                    timer: 4000
                });
            }
        } else {
            try {
                if (window.supabase) {
                    supabaseClient = window.supabase.createClient(supabaseUrl, supabaseKey);
                } else {
                    isCanvasPreview = true;
                }
            } catch (e) {
                console.warn("Supabase init error:", e);
                isCanvasPreview = true;
            }
        }

        // GLOBAL APP STATE
        let globalProducts = [];
        let globalOrders = [];
        let cart = [];
        let currentCategory = 'all';
        let currentLang = 'tl';
        let currentCurrency = 'USD';
        let exchangeRate = 15500;
        
        let activeModalProduct = null;
        let activeTrackedOrder = null;
        let leafletMapInstance = null;

        // --- Toggle Status Sembunyi Nama Admin Login ---
        let isAdminNameVisible = false;

        function toggleAdminNameVisibility() {
            isAdminNameVisible = !isAdminNameVisible;
            updateAdminNameDisplay();
        }

        function updateAdminNameDisplay() {
            const label = document.getElementById('admin-logged-in-label');
            const icon = document.getElementById('admin-name-eye-icon');
            if (!label) return;

            const currentAdmin = adminState.adminId || 'andredc';
            if (isAdminNameVisible) {
                label.textContent = currentAdmin;
                if (icon) icon.className = "fa-solid fa-eye text-gray-600 hover:text-serprima transition cursor-pointer";
            } else {
                label.textContent = '\u2022\u2022\u2022\u2022\u2022\u2022';
                if (icon) icon.className = "fa-solid fa-eye-slash text-gray-400 hover:text-serprima transition cursor-pointer";
            }
        }

        function toggleInputVisibility(inputId, iconId) {
            const input = document.getElementById(inputId);
            const icon = document.getElementById(iconId);
            if (!input || !icon) return;
            if (input.type === 'password') {
                input.type = 'text';
                icon.className = 'fa-solid fa-eye text-sm text-gray-600';
            } else {
                input.type = 'password';
                icon.className = 'fa-solid fa-eye-slash text-sm text-gray-400';
            }
        }

        // --- Modal Image Swipe Variables ---
        let modalImagesList = [];
        let modalImageCurrentIdx = 0;
        let touchStartX = 0;
        let touchEndX = 0;

        // Persistent Admin Authentication Credentials
        let savedAdminId = localStorage.getItem('serprima_admin_id') || 'andredc';
        let savedAdminPass = localStorage.getItem('serprima_admin_pass') || 'andredc2026';
        let adminState = {
            isLoggedIn: false,
            adminId: savedAdminId,
            adminPass: savedAdminPass,
            masterId: 'andre de carvalho',
            masterPass: '@02121991'
        };

        let editingProductId = null;
        let adminMainImages = [''];
        let adminVariantRows = [];
        let adminBannerImages = [];

        let currentOrderFilter = 'all';
        let splashGreetingInterval = null;

        function startSplashGreetingCycle() {
            const welcomeEl = document.getElementById('splash-welcome-text');
            if (!welcomeEl) return;

            const greetings = [
                "Benvindu Mai",
                "Selamat Datang",
                "Welcome",
                "Bem-vindo"
            ];
            let idx = 0;

            splashGreetingInterval = setInterval(() => {
                idx = (idx + 1) % greetings.length;
                welcomeEl.style.opacity = '0';
                setTimeout(() => {
                    if (welcomeEl) {
                        welcomeEl.innerText = greetings[idx];
                        welcomeEl.style.opacity = '1';
                    }
                }, 180);
            }, 600);
        }

        let bannerData = {
            tag: "PROMO LORON NE'E NIAN",
            title: "Sosa Fasil, Lais no Seguru 100%",
            subtitle: "Produtu sira ne'ebé auténtiku no ho kualidade aas",
            images: [
                "https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=800&auto=format&fit=crop&q=80",
                "https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=800&auto=format&fit=crop&q=80"
            ]
        };
        let currentBannerIndex = 0;
        let bannerTimer = null;

        let isDarkMode = localStorage.getItem('serprima_dark_mode') === 'true';

        function applyDarkMode() {
            const btn = document.getElementById('dark-mode-toggle-btn');
            if (isDarkMode) {
                document.body.classList.add('dark-mode');
                if (btn) btn.innerHTML = '<i class="fa-solid fa-sun text-amber-300 text-sm"></i>';
            } else {
                document.body.classList.remove('dark-mode');
                if (btn) btn.innerHTML = '<i class="fa-solid fa-moon text-yellow-300 text-sm"></i>';
            }
        }

        function toggleDarkMode() {
            isDarkMode = !isDarkMode;
            localStorage.setItem('serprima_dark_mode', isDarkMode);
            applyDarkMode();
            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    icon: 'info',
                    title: isDarkMode ? 'Modu Nakukun (Dark Mode)' : 'Modu Naroman (Normal Mode)',
                    text: isDarkMode ? 'Modu nakukun hetan ativa.' : 'Modu naroman hetan ativa.',
                    toast: true,
                    position: 'bottom-end',
                    showConfirmButton: false,
                    timer: 1500
                });
            }
        }

        // Dynamic Shop Branding, Theme Color, Payment Methods (with QR Code) & Expeditions
        let shopSettings = {
            brandName: 'Serprima Online Shop',
            brandLogoUrl: '', 
            themeColor: '#e53e3e',
            imageCompression: 'medium',
            copyrightText: '@Serprima Unipessoal, Lda',
            systemCraftedText: 'System Crafted by DigitalNetCare @copyright',
            socialWa: 'https://wa.me/67074026697',
            socialFb: '#',
            socialIg: '#',
            socialYt: '#',
            socialTiktok: '#',
            socialWeb: '#',
            socialEmail: 'mailto:info@serprima.com',
            socialPhone: 'tel:+67074026697',
            socialMap: 'https://maps.google.com/?q=Dili+Timor-Leste',
            socialGdrive: '#',
            currency: 'USD',
            exchangeRate: 15500,
            categories: [
                "Moda",
                "Elektrónika",
                "Produtu Dijital",
                "Uma Laran",
                "Asesóriu"
            ],
            paymentMethods: [
                { name: "💵 COD (Selu iha Fatin / Bayar di Tempat)", qrCode: "" },
                { name: "🏦 BNCTL / Mandiri Bank Transfer", qrCode: "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=BNCTL-SERPRIMA-123456789" },
                { name: "📱 MOSAN / Telemor E-Wallet", qrCode: "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=MOSAN-SERPRIMA-74026697" }
            ],
            expeditions: [
                "🛵 Kurir Toko (Area Dili)",
                "🚌 Angkuna / Bus Inter-Distritu",
                "🏪 Foti Rasik iha Loja (Self Pick Up)"
            ],
            bannerData: bannerData
        };

        let adminPaymentMethods = [...shopSettings.paymentMethods];
        let adminExpeditions = [...shopSettings.expeditions];
        let adminCategories = [...shopSettings.categories];

        function renderCheckoutDropdowns() {
            const paySelect = document.getElementById('checkout-payment-method');
            const expSelect = document.getElementById('checkout-expedition');

            if (paySelect && shopSettings.paymentMethods) {
                paySelect.innerHTML = '';
                shopSettings.paymentMethods.forEach((pm, idx) => {
                    const pmName = (typeof pm === 'object' && pm !== null) ? pm.name : String(pm);
                    const pmQr = (typeof pm === 'object' && pm !== null) ? (pm.qrCode || '') : '';

                    const opt = document.createElement('option');
                    opt.value = pmName;
                    opt.innerText = pmName;
                    opt.setAttribute('data-qr', pmQr);
                    if (idx === 0) opt.selected = true;
                    paySelect.appendChild(opt);
                });
            }

            if (expSelect && shopSettings.expeditions) {
                expSelect.innerHTML = '';
                shopSettings.expeditions.forEach(ex => {
                    const opt = document.createElement('option');
                    opt.value = ex;
                    opt.innerText = ex;
                    expSelect.appendChild(opt);
                });
            }

            onPaymentMethodChange();
        }

        function onPaymentMethodChange() {
            const paySelect = document.getElementById('checkout-payment-method');
            const qrBox = document.getElementById('checkout-qr-box');
            const qrImg = document.getElementById('checkout-qr-img');
            const proofBox = document.getElementById('checkout-proof-box');

            if (!paySelect) return;
            const selectedOpt = paySelect.options[paySelect.selectedIndex];
            const qrUrl = selectedOpt ? selectedOpt.getAttribute('data-qr') : '';

            if (qrUrl && qrUrl.trim() !== '') {
                if (qrImg) qrImg.src = qrUrl;
                if (qrBox) qrBox.classList.remove('hidden');
                if (proofBox) proofBox.classList.remove('hidden');
            } else {
                if (qrBox) qrBox.classList.add('hidden');
                if (proofBox) proofBox.classList.add('hidden');
            }
        }

        function renderClientCategories() {
            const container = document.getElementById('client-category-container');
            if (!container) return;
            
            container.innerHTML = '';
            
            const t = translations[currentLang] || translations['tl'];
            const allText = t.cat_all || 'Hotu';

            // Button ALL (Static Pertama)
            const btnAll = document.createElement('button');
            btnAll.onclick = () => filterCategory('all');
            btnAll.className = currentCategory === 'all' 
                ? 'cat-btn bg-serprima text-white px-4 py-2 rounded-full whitespace-nowrap shadow-sm transition cursor-pointer'
                : 'cat-btn bg-white hover:bg-gray-100 text-gray-700 px-4 py-2 rounded-full whitespace-nowrap border transition cursor-pointer';
            btnAll.innerText = allText;
            container.appendChild(btnAll);

            // Dynamic categories dari shopSettings
            if (shopSettings.categories && Array.isArray(shopSettings.categories)) {
                shopSettings.categories.forEach(cat => {
                    const btn = document.createElement('button');
                    btn.onclick = () => filterCategory(cat);
                    btn.className = currentCategory === cat 
                        ? 'cat-btn bg-serprima text-white px-4 py-2 rounded-full whitespace-nowrap shadow-sm transition cursor-pointer'
                        : 'cat-btn bg-white hover:bg-gray-100 text-gray-700 px-4 py-2 rounded-full whitespace-nowrap border transition cursor-pointer';
                    btn.innerText = getLocalizedCategoryName(cat) || cat;
                    container.appendChild(btn);
                });
            }
        }

        function renderAdminCategoryDropdown() {
            const select = document.getElementById('admin-p-category');
            if (!select) return;
            select.innerHTML = '';
            
            if (shopSettings.categories && Array.isArray(shopSettings.categories)) {
                shopSettings.categories.forEach(cat => {
                    const opt = document.createElement('option');
                    opt.value = cat;
                    opt.innerText = cat;
                    select.appendChild(opt);
                });
            }
        }

        function applyBrandSettings() {
            const headerContainer = document.getElementById('header-brand-container');
            
            // Update Splash Screen Elements
            const splashLogo = document.getElementById('splash-logo-container');
            if (splashLogo) {
                if (shopSettings.brandLogoUrl && shopSettings.brandLogoUrl.trim() !== '') {
                    splashLogo.innerHTML = `<img src="${shopSettings.brandLogoUrl}" alt="${shopSettings.brandName}" class="w-full h-full object-contain">`;
                } else {
                    splashLogo.innerHTML = `<i class="fa-solid fa-bag-shopping text-4xl text-serprima"></i>`;
                }
            }
            const splashName = document.getElementById('splash-brand-name');
            if (splashName) {
                splashName.innerText = shopSettings.brandName || 'Serprima Online Shop';
            }

            if (headerContainer) {
                if (shopSettings.brandLogoUrl && shopSettings.brandLogoUrl.trim() !== '') {
                    headerContainer.innerHTML = `
                        <img src="${shopSettings.brandLogoUrl}" alt="${shopSettings.brandName}" 
                            onerror="this.onerror=null; this.src='';"
                            class="h-8 max-w-[120px] object-contain rounded bg-white/10 p-0.5 border border-white/20">
                        <span class="text-xl sm:text-2xl font-black tracking-tight text-white">${shopSettings.brandName}</span>
                    `;
                } else {
                    headerContainer.innerHTML = `
                        <i class="fa-solid fa-bag-shopping"></i>
                        <span class="text-xl sm:text-2xl font-black tracking-tight text-white">${shopSettings.brandName}</span>
                    `;
                }
            }

            const footerTitle = document.getElementById('footer-brand-title');
            if (footerTitle) footerTitle.innerText = shopSettings.brandName;

            const footerCopy = document.getElementById('footer-custom-copyright');
            if (footerCopy) {
                footerCopy.innerText = shopSettings.copyrightText !== undefined ? shopSettings.copyrightText : '@Serprima Unipessoal, Lda';
                footerCopy.style.display = (shopSettings.copyrightText === "") ? "none" : "block";
            }

            const footerCrafted = document.getElementById('footer-system-crafted');
            if (footerCrafted) {
                if (shopSettings.systemCraftedText === "") {
                    footerCrafted.style.display = "none";
                } else {
                    footerCrafted.style.display = "block";
                    footerCrafted.innerText = shopSettings.systemCraftedText !== undefined ? shopSettings.systemCraftedText : 'System Crafted by DigitalNetCare @copyright';
                }
            }

            const imageComp = document.getElementById('admin-image-compression');
            if (imageComp) imageComp.value = shopSettings.imageCompression || 'medium';

            if (document.getElementById('admin-brand-name')) document.getElementById('admin-brand-name').value = shopSettings.brandName || 'Serprima Online Shop';
            if (document.getElementById('admin-brand-logo-url')) {
                document.getElementById('admin-brand-logo-url').value = shopSettings.brandLogoUrl || '';
                previewBrandLogoAdmin(shopSettings.brandLogoUrl || '');
            }
            if (document.getElementById('admin-footer-copy-text')) document.getElementById('admin-footer-copy-text').value = shopSettings.copyrightText !== undefined ? shopSettings.copyrightText : '@Serprima Unipessoal, Lda';
            if (document.getElementById('admin-footer-crafted-text')) document.getElementById('admin-footer-crafted-text').value = shopSettings.systemCraftedText !== undefined ? shopSettings.systemCraftedText : 'System Crafted by DigitalNetCare @copyright';

            if (document.getElementById('footer-wa')) document.getElementById('footer-wa').href = shopSettings.socialWa || 'https://wa.me/67074026697';
            if (document.getElementById('footer-fb')) document.getElementById('footer-fb').href = shopSettings.socialFb || '#';
            if (document.getElementById('footer-ig')) document.getElementById('footer-ig').href = shopSettings.socialIg || '#';
            if (document.getElementById('footer-yt')) document.getElementById('footer-yt').href = shopSettings.socialYt || '#';
            if (document.getElementById('footer-tiktok')) document.getElementById('footer-tiktok').href = shopSettings.socialTiktok || '#';
            if (document.getElementById('footer-web')) document.getElementById('footer-web').href = shopSettings.socialWeb || '#';
            if (document.getElementById('footer-email')) document.getElementById('footer-email').href = shopSettings.socialEmail || 'mailto:info@serprima.com';
            if (document.getElementById('footer-phone')) document.getElementById('footer-phone').href = shopSettings.socialPhone || 'tel:+67074026697';
            if (document.getElementById('footer-map')) document.getElementById('footer-map').href = shopSettings.socialMap || 'https://maps.google.com/?q=Dili+Timor-Leste';
            if (document.getElementById('footer-gdrive')) document.getElementById('footer-gdrive').href = shopSettings.socialGdrive || '#';

            if (document.getElementById('admin-social-wa')) document.getElementById('admin-social-wa').value = shopSettings.socialWa || 'https://wa.me/67074026697';
            if (document.getElementById('admin-social-fb')) document.getElementById('admin-social-fb').value = shopSettings.socialFb || '#';
            if (document.getElementById('admin-social-ig')) document.getElementById('admin-social-ig').value = shopSettings.socialIg || '#';
            if (document.getElementById('admin-social-yt')) document.getElementById('admin-social-yt').value = shopSettings.socialYt || '#';
            if (document.getElementById('admin-social-tiktok')) document.getElementById('admin-social-tiktok').value = shopSettings.socialTiktok || '#';
            if (document.getElementById('admin-social-web')) document.getElementById('admin-social-web').value = shopSettings.socialWeb || '#';
            if (document.getElementById('admin-social-email')) document.getElementById('admin-social-email').value = shopSettings.socialEmail || 'mailto:info@serprima.com';
            if (document.getElementById('admin-social-phone')) document.getElementById('admin-social-phone').value = shopSettings.socialPhone || 'tel:+67074026697';
            if (document.getElementById('admin-social-map')) document.getElementById('admin-social-map').value = shopSettings.socialMap || 'https://maps.google.com/?q=Dili+Timor-Leste';
            if (document.getElementById('admin-social-gdrive')) document.getElementById('admin-social-gdrive').value = shopSettings.socialGdrive || '#';

            applyThemeColor(shopSettings.themeColor);
            renderCheckoutDropdowns();
            renderClientCategories();
            renderAdminCategoryDropdown();
        }

        const translations = {
            tl: {
                meta_title: "Serprima - Sosa Matenek & Lais",
                meta_desc: "Hetok produtu oin-oin ne'ebé ó mehi ho folin di'ak no baratu liu.",
                sold_label: "Fa'an Ona",
                admin_p_search_ph: "Buka produtu (Naran, Kategoria, Varian, ID, Presu)...",
                admin_p_search_count: "Hetan:",
                admin_cat_title: "Kategoria Produtu (Aumenta & Aranja Urutan)",
                admin_cat_sub: "Muda, aumenta ka aranja urutan kategoria produtu ne'ebé mosu.",
                admin_cat_add_btn: "Aumenta Kategoria",
                splash_welcome: "Benvindu Mai",
                nav_home: "Varanda",
                nav_track: "Rastreia",
                nav_cart: "Kariñu",
                nav_admin: "Painel Admin",
                search_placeholder: "Buka produtu iha ne'e...",
                banner_tag: "PROMO LORON NE'E NIAN",
                banner_title: "Sosa Fasil, Lais no Seguru 100%",
                banner_sub: "Produtu sira ne'ebé auténtiku no ho kualidade aas",
                banner_btn_shop: "Sosa Agora",
                banner_btn_track: "Status Pedidu",
                catalog_title: "Katálogu Produtu",
                refresh_btn: "Atualiza",
                cat_all: "Hotu",
                cat_moda: "Moda",
                cat_elektronika: "Elektrónika",
                cat_digital: "Produtu Dijital",
                cat_home: "Uma Laran",
                cat_accessories: "Asesóriu",
                new_arrival: "Sasan Foun",
                select_variant: "Hare Foto Utama / Pili Variasaun",
                desc_label: "Deskrisaun Produtu",
                ask_wa: "Husu via WA",
                add_cart: "+ Kariñu",
                empty_category: "La iha produtu iha kategoria ne'e.",
                loading_products: "Buka dadus produtu...",
                cart_title: "Kariñu Kompra",
                total_order: "Total Pedidu:",
                get_gps: "Hetan Ha'u nia Lokalizasaun (Dili Rota GPS)",
                name_placeholder: "Naran Kompletu (Nama Lengkap)",
                address_placeholder: "Enderesu Kompletu (Alamat Rumah / Dili)",
                pay_method_label: "Métodu Pagamentu (Selu)",
                scan_qr_label: "Skena QR Code atu Selu (Pagamamentu Uluk)",
                upload_proof_label: "Anexa Komprovativo Pagamentu (Foto Bukti)",
                proof_required_warn: "Favór anexa foto komprovativo pagamentu uluk!",
                courier_label: "Hili Métodu Enviu / Kurir",
                btn_checkout: "Korsia via WhatsApp (Direct Checkout)",
                track_title: "Rastreia Pedidu (Tracking Live)",
                track_placeholder: "Kartaun Pedidu / Kode Order (#SERP-...)",
                search_status: "Buka Status",
                order_code_lbl: "Kode Pedidu:",
                client_name_lbl: "Naran Kliante:",
                curr_status_lbl: "Status Agora:",
                step_received: "Simu",
                step_process: "Prosesu",
                step_shipped: "Envia (Dalan)",
                step_arrived: "To'o Ona",
                print_a4: "Nota A4 Kór",
                print_thermal: "Termal Kasir",
                live_map_route: "Live Peta Rute Pengiriman (Dili)",
                map_sub: "Menampilkan Rute Pengiriman dari Pusat Serprima Dili ke Lokasi Pembeli",
                track_empty_prompt: "Hatama Ita-nia Kode Pedidu atu haree status & rute entrega live.",
                admin_panel_title: "Painél Admin Serprima",
                admin_login_locked: "Asesu Ho Xave Admin",
                admin_login_sub: "Kria ID no Password atu jere sistema.",
                admin_id_lbl: "ID Admin",
                admin_id_ph: "Hatama ID Admin",
                admin_pass_lbl: "Password Admin",
                admin_login_btn: "Entra Dashboard",
                forgot_pass_btn: "Haluha Password? (Master Reset)",
                master_reset_title: "Master Reset Password",
                master_reset_sub: "Rai ID Master no Password Master.",
                master_id_lbl: "ID Master",
                master_pass_lbl: "Password Master",
                new_admin_id_lbl: "ID Admin Foun",
                new_admin_pass_lbl: "Password Admin Foun",
                master_reset_btn: "Verifika & Reset Password",
                back_login_btn: "Filiu ba Entra Admin",
                admin_tab_products: "Posta Produtu & Variasaun",
                admin_tab_orders: "Dadus Pedidu (Orders)",
                admin_tab_currency: "Kursu Osan",
                admin_tab_banner: "Jere Banner Slider",
                admin_tab_social: "Logo, Brand, Selu & Kurir",
                admin_orders_title: "Lista Pedidu & Relatóriu Vendas",
                admin_btn_print_report: "Imprime Relatóriu",
                admin_filter_label: "Filtru:",
                admin_filter_all: "Hotu",
                admin_filter_today: "Ohin",
                admin_filter_week: "Semana Ne'e",
                admin_filter_month: "Fulan Ne'e",
                admin_filter_year: "Tinan Ne'e",
                admin_filter_custom: "Escolha Kalendáriu",
                admin_date_from: "Husi Data:",
                admin_date_to: "To'o Data:",
                admin_btn_apply_date: "Aplika Data",
                report_title: "RELATÓRIU VENDAS",
                report_period: "Períodu Relatóriu:",
                report_printed: "Imprime iha:",
                report_col_no: "Nu.",
                report_col_date: "Data",
                report_col_code: "Kode Pedidu",
                report_col_customer: "Kliante & Info",
                report_col_status: "Status",
                report_col_total: "Total Sosan",
                report_summary_count: "Total Pedidu Relatóriu Ne'e:",
                report_summary_transaction: "Transasaun",
                report_summary_gross: "TOTAL OMSET BRUTU:",
                report_footer_auto: "Imprime automatikamente husi Sistema",
                admin_prod_list_title: "Lista Produtu Ativu (Aranja & Edita)",
                admin_prod_add_btn: "Aumenta Produtu Foun",
                admin_prod_col_no: "Nu",
                admin_prod_col_img: "Imajen",
                admin_prod_col_name: "Produtu",
                admin_prod_col_price: "Presu Fa'an",
                admin_prod_col_orig: "Presu Tuan",
                admin_prod_col_var: "Variasaun",
                admin_prod_col_act: "Asaun & Urutan",
                admin_prod_btn_edit: "Edita",
                admin_prod_btn_del: "Hamos",
                admin_curr_title: "Konfigurasaun Kursu & Mata Uang",
                admin_curr_active: "Mata Uang Ativu iha App",
                admin_curr_rate: "Valór Kursu (1 USD = hira IDR?)",
                admin_curr_btn: "Aplika Presu Global",
                gps_detecting: "Buka hela Lokasaun GPS akuratu...",
                gps_swal_title: "Buka Sinyál GPS maka'as...",
                gps_swal_html: "Sistema buka hela satélite atu tranka ita-nia lokasaun <b>exatu agora</b>.<br><br><b class='text-red-600'>IMPORTANTE:</b> Favor loka GPS/Lokasaun iha Ita-nia HP no hela iha fatin luan.",
                gps_locked_btn: "Lokasaun Akuratu Trankadu",
                gps_locked_title: "Lokasaun Super Akuratu Trankadu!",
                gps_locked_html: "Akurasaun Radius: <b>±{acc} metru</b><br><br>{addr}",
                gps_failed_btn: "Gagal Foti GPS (Preenxe Manual)",
                gps_failed_title: "Sinyál GPS Fraku/Mate",
                gps_failed_html: "<b>Labele foti lokasaun atual ne'ebé akuratu.</b><br><br>Favor loka GPS HP (modu Akurasaun Aas) no keta hela iha kuartu laran.",
                gps_unsupported: "Browser la suporta GPS",
                admin_order_col_code: "Kode Pedidu",
                admin_order_col_buyer: "Sosa-na'in & Tempu",
                admin_order_col_method: "Metode & Ekspedisaun",
                admin_order_col_total: "Total",
                admin_order_col_status: "Status",
                admin_order_col_update: "Muda Status",
                admin_order_col_action: "Asaun / Imprime",
                admin_order_pay: "Selu:",
                admin_order_courier: "Kurir:",
                admin_order_btn_del: "Hamos",
                admin_order_empty: "Seidauk iha pedidu ba filtru ne'e.",
                admin_order_print_a4: "Imprime Nota A4 Kór",
                admin_order_print_thermal: "Imprime Termal",
                admin_order_proof_btn: "Haree Komprovativu",
                admin_form_title_add: "Aumenta / Posta Produtu Foun",
                admin_form_title_edit: "Edita Produtu",
                admin_p_title_lbl: "Naran Produtu",
                admin_p_title_ph: "Ezemplu: Sapatu Sneaker Pro",
                admin_p_price_lbl: "Presu Fa'an Aktual",
                admin_p_price_ph: "Ezemplu: 15 (ba $15)",
                admin_p_orig_lbl: "Presu Asli (Presu Tuan) - Opsional",
                admin_p_orig_ph: "Ezemplu: 20 (Rai mamuk se la iha diskontu)",
                admin_p_cat_lbl: "Kategoria",
                admin_p_badge_lbl: "Label Kustom (Badge)",
                admin_p_badge_ph: "Ezemplu: Promo / Terlaris",
                admin_p_stock_lbl: "Sisa Stok",
                admin_p_stock_ph: "Ezemplu: 5 (Isi 0 = Habis)",
                admin_p_rating_lbl: "Bintang (Rating)",
                admin_p_rating_ph: "Ezemplu: 5.0",
                admin_p_sold_lbl: "Nu. Fa'an Ona",
                admin_p_sold_ph: "Ezemplu: 150",
                admin_p_main_imgs_lbl: "Foto Prinsipál Produtu (Bele Aumenta Barak)",
                admin_p_main_imgs_sub: "URL ka Upload Fila Husi Kaitu",
                admin_p_add_url_btn: "Aumenta URL Foto",
                admin_p_upload_btn: "Upload Foto",
                admin_p_variants_lbl: "Sub-Variasaun / Spesifikasaun Produtu",
                admin_p_variants_sub: "Aumenta variasaun ho foto espesiál no presu ne'ebé oin-oin",
                admin_p_add_variant_btn: "Aumenta Variasaun",
                admin_p_desc_lbl: "Deskrisaun Produtu",
                admin_p_desc_ph: "Kria deskrisaun kompletu produtu nian...",
                admin_p_save_btn: "Rai Produtu",
                admin_p_update_btn: "Atualiza Produtu",
                admin_p_cancel_btn: "Kansela / Taka",
                admin_banner_title: "Jere Promo Banner Slider",
                admin_banner_tag_lbl: "Tag Promo Header",
                admin_banner_title_lbl: "Títulu Banner",
                admin_banner_sub_lbl: "Sub-títulu Banner",
                admin_banner_list_lbl: "Lista Foto Banner Slider (Auto-Slide)",
                admin_banner_list_sub: "Paste URL imajen banner iha ne'e ka upload husi telemóvel/laptop",
                admin_banner_save_btn: "Rai Banner Slider ba Database",
                admin_social_header: "Konfigurasaun Logo, Brand, Kór Tema, Métodu Selu (ho QR) & Kurir",
                admin_social_brand_name: "Naran Loja (Mosu iha Header & Nota)",
                admin_social_pay_title: "Métodu Selu & Pagamentu ho QR Code Scan",
                admin_social_pay_sub: "Aumenta naran banku/métodu ho Link Imajen / Upload QR Code Selu nian",
                admin_social_pay_add_btn: "Aumenta Métodu & QR",
                admin_social_pay_method_num: "Métodu Selu #",
                admin_btn_delete: "Hapus",
                admin_social_pay_name_lbl: "Naran Banku / Métodu",
                admin_social_pay_name_ph: "Ezemplu: 🏦 Bank BNCTL / Mandiri / MOSAN",
                admin_social_pay_qr_lbl: "Link Imajen QR Code Scan",
                admin_btn_upload: "Upload Imajen",
                admin_social_pay_qr_ph: "https://... (Paste URL Imajen QR)",
                admin_social_pay_qr_preview: "Preview QR Scan:",
                admin_social_pay_qr_empty: "Seidauk iha QR Code (Sistema la husu komprovativu se QR mamuk)",
                admin_social_exp_title: "Opsaun Ekspedisaun / Kurir",
                admin_social_exp_sub: "Aumenta, edita ka hapus opsaun kurir ne'ebé kliante bele hili",
                admin_social_exp_add_btn: "+ Aumenta Kurir",
                admin_social_exp_ph: "Ezemplu: 🛵 Kurir Loja (Área Dili)",
                admin_social_theme_title: "Kór Tema Sistema nian (Muda Real-Time ba Kliante & Admin)",
                admin_social_theme_preset: "Opsaun Kór Lais:",
                admin_social_logo_title: "Imajen Logo Loja (Mosu iha Header Website & Nota)",
                admin_social_logo_ph: "https://... (URL Imajen Logo)",
                admin_social_logo_upload_btn: "Upload Logo",
                admin_social_logo_preview: "Preview Logo:",
                admin_social_logo_empty: "Seidauk iha logo (Uza ikon padraun)",
                admin_social_compress_title: "Kualidade & Rezolusaun Imajen (Otimizasaun Loading Sistema)",
                admin_social_compress_sub: "Sistema sei komprime imajen produtu, varian, no banner ne'ebé Ita upload.",
                admin_comp_low: "Ki'ik (Rezolusaun Kraik - Lais tebes, Poupa Database)",
                admin_comp_med: "Mediu (Rezolusaun Klaran - Balansu Kualidade & Lais)",
                admin_comp_high: "Boot (Rezolusaun As - Detallu As)",
                admin_social_copy_lbl: "Testu Copyright Footer & Entidade Legal",
                admin_social_crafted_lbl: "Testu System Crafted (Kredit Developer)",
                admin_social_wa_lbl: "Link WhatsApp",
                admin_social_fb_lbl: "Link Facebook",
                admin_social_ig_lbl: "Link Instagram",
                admin_social_yt_lbl: "Link YouTube",
                admin_social_tiktok_lbl: "Link TikTok",
                admin_social_web_lbl: "Link Website (URL)",
                admin_social_email_lbl: "Email Kontak (mailto:)",
                admin_social_phone_lbl: "Nu. Telefone Kontak (tel:)",
                admin_social_map_lbl: "Link Lokasaun Mapa (Google Maps)",
                admin_social_gdrive_lbl: "Link Google Drive (Fila / Katálogu PDF)",
                admin_social_save_btn: "Rai Brand, Selu, QR, Kurir & Sosmed",
                admin_logged_in_as: "Tama nu'udar:",
                admin_logout_btn: "Sai (Logout)",
                stock_left: "Sisa Stok: ",
                stock_empty: "Stok Mamuk (Habis)",
                stock_empty_msg: "Deskulpa, produtu ne'e stok mamuk (habis) hela.",
                wa_inq_greeting: "Halo {brand}, ha'u hakarak husu kona-ba produtu ne'e:",
                wa_inq_cat: "Kategoria",
                wa_inq_price: "Presu",
                wa_inq_var: "Varian/Spesifikasaun",
                wa_inq_loc: "Naran Lokasi / Enderesu",
                wa_inq_route: "Rute Maps",
                wa_inq_link: "Link Produtu",
                wa_inq_closing: "Favór fornese informasaun klara. Obrigadu!",
                wa_co_header: "PEDIDU FOUN (CHECKOUT)",
                wa_co_code: "KODE PEDIDU",
                wa_co_name: "Naran",
                wa_co_addr: "Enderesu",
                wa_co_pay: "Selu (Pagamentu)",
                wa_co_proof: "Komprovativo Pagamentu",
                wa_co_attached: "Anexadu",
                wa_co_courier: "Ekspedisi / Kurir",
                wa_co_items: "RINCIAN SASAN",
                wa_co_qty: "Ktd",
                wa_co_total: "TOTAL PEDIDU",
                wa_co_track: "Link Live Tracking Pedidu",
                wa_co_note: "NOTA",
                wa_co_note_msg: "Komprovativo pagamentu mós haruka iha chat WhatsApp ne'e.",
                wa_co_closing: "Obrigado barak! (Direktementu husi Web App)",
                copy_price: "Presu",
                copy_detail: "Hare Detallu / Sosa Agora",
                swal_copy_success: "Link Kopia Ona!",
                swal_copy_success_msg: "Tautan & info produtu kopia ona, prontu atu paste iha WhatsApp/FB.",
                swal_cart_empty: "Kariñu Mamuk",
                swal_cart_empty_msg: "Favór hili produtu uluk!",
                swal_data_incomplete: "Dadus Inkompletu",
                swal_data_incomplete_msg: "Preenxe Ita-nia Naran no Enderesu Uma!",
                swal_proof_req: "Komprovativu Pagamentu Wajib",
                swal_process_pay: "Prosesa Pagamentu...",
                swal_process_pay_msg: "Komprime no rai foto komprovativu...",
                swal_order_success: "Pedidu Rejista Ona!",
                swal_order_success_msg: "Kode Pedidu Ita nian: {code}. Favór haruka mensajen & anexa foto komprovativu iha WhatsApp.",
                swal_btn_send_wa: "Haruka via WhatsApp",
                swal_add_cart: "Adisionadu ba Kariñu!",
                swal_add_cart_msg: "{title} ({var}) tama ona ba kariñu."
            },
            id: {
                meta_title: "Serprima - Belanja Cerdas & Cepat",
                meta_desc: "Temukan berbagai produk impianmu dengan penawaran terbaik dan harga termurah.",
                sold_label: "Terjual",
                admin_p_search_ph: "Cari produk pintar (Nama, Kategori, Varian, ID, Harga)...",
                admin_p_search_count: "Ditemukan:",
                admin_cat_title: "Kategori Produk (Tambah & Atur Urutan)",
                admin_cat_sub: "Ubah, tambah, atau atur urutan kategori produk yang tampil.",
                admin_cat_add_btn: "Tambah Kategori",
                splash_welcome: "Selamat datang di",
                nav_home: "Beranda",
                nav_track: "Lacak Order",
                nav_cart: "Keranjang",
                nav_admin: "Panel Admin",
                search_placeholder: "Cari produk di sini...",
                banner_tag: "PROMO HARI INI",
                banner_title: "Belanja Mudah, Cepat & Aman 100%",
                banner_sub: "Produk Asli & Berkualitas Tinggi",
                banner_btn_shop: "Beli Sekarang",
                banner_btn_track: "Status Pesanan",
                catalog_title: "Katalog Produk",
                refresh_btn: "Segarkan",
                cat_all: "Semua",
                cat_moda: "Fashion",
                cat_elektronika: "Elektronik",
                cat_digital: "Produk Digital",
                cat_home: "Rumah Tangga",
                cat_accessories: "Aksesoris",
                new_arrival: "Produk Baru",
                select_variant: "Lihat Foto Utama / Pilih Varian",
                desc_label: "Deskripsi Produk",
                ask_wa: "Tanya via WA",
                add_cart: "+ Keranjang",
                empty_category: "Tidak ada produk di kategori ini.",
                loading_products: "Memuat data produk...",
                cart_title: "Keranjang Belanja",
                total_order: "Total Pesanan:",
                get_gps: "Ambil Lokasi Saya (GPS Rute Dili)",
                name_placeholder: "Nama Lengkap",
                address_placeholder: "Alamat Lengkap (Rumah / Dili)",
                pay_method_label: "Metode Pembayaran",
                scan_qr_label: "Scan QR Code untuk Pembayaran (Bayar Dulu)",
                upload_proof_label: "Unggah Foto Bukti Transfer / Pembayaran",
                proof_required_warn: "Silakan unggah foto bukti pembayaran terlebih dahulu!",
                courier_label: "Pilih Ekspedisi / Kurir",
                btn_checkout: "Pesan via WhatsApp (Direct Checkout)",
                track_title: "Lacak Pesanan (Live Tracking)",
                track_placeholder: "Kode Pesanan (#SERP-...)",
                search_status: "Cari Status",
                order_code_lbl: "Kode Pesanan:",
                client_name_lbl: "Nama Pembeli:",
                curr_status_lbl: "Status Saat Ini:",
                step_received: "Diterima",
                step_process: "Diproses",
                step_shipped: "Dikirim",
                step_arrived: "Sampai",
                print_a4: "Nota A4 Warna",
                print_thermal: "Thermal Kasir",
                live_map_route: "Live Peta Rute Pengiriman (Dili)",
                map_sub: "Menampilkan Rute Pengiriman dari Pusat Serprima Dili ke Lokasi Pembeli",
                track_empty_prompt: "Ketik Kode Pesanan Anda untuk melihat status & live rute pengiriman.",
                admin_panel_title: "Panel Admin Serprima",
                admin_login_locked: "Akses Terkunci Admin",
                admin_login_sub: "Masukkan ID dan Password untuk kelola sistem.",
                admin_id_lbl: "ID Admin",
                admin_id_ph: "Masukkan ID Admin",
                admin_pass_lbl: "Password Admin",
                admin_login_btn: "Login Dashboard",
                forgot_pass_btn: "Lupa Password? (Master Reset)",
                master_reset_title: "Master Reset Password",
                master_reset_sub: "Masukkan Otentikasi Master ID & Password.",
                master_id_lbl: "ID Master",
                master_pass_lbl: "Password Master",
                new_admin_id_lbl: "ID Admin Baru",
                new_admin_pass_lbl: "Password Admin Baru",
                master_reset_btn: "Verifikasi & Reset Password",
                back_login_btn: "Kembali ke Login Admin",
                admin_tab_products: "Post Barang & Varian",
                admin_tab_orders: "Data Pedidu (Orders)",
                admin_tab_currency: "Kurs Mata Uang",
                admin_tab_banner: "Atur Banner Slider",
                admin_tab_social: "Logo, Brand, Pembayaran & Kurir",
                admin_orders_title: "Daftar Pesanan Masuk & Laporan Jualan",
                admin_btn_print_report: "Cetak Laporan",
                admin_filter_label: "Filter:",
                admin_filter_all: "Semua",
                admin_filter_today: "Hari Ini",
                admin_filter_week: "Minggu Ini",
                admin_filter_month: "Bulan Ini",
                admin_filter_year: "Tahun Ini",
                admin_filter_custom: "Pilih Kalender",
                admin_date_from: "Dari Tanggal:",
                admin_date_to: "Sampai Tanggal:",
                admin_btn_apply_date: "Terapkan Tanggal",
                report_title: "LAPORAN PENJUALAN",
                report_period: "Periode Laporan:",
                report_printed: "Dicetak:",
                report_col_no: "No",
                report_col_date: "Tanggal",
                report_col_code: "Kode Order",
                report_col_customer: "Pelanggan & Info",
                report_col_status: "Status",
                report_col_total: "Total Pembelian",
                report_summary_count: "Total Pesanan Laporan Ini:",
                report_summary_transaction: "Transaksi",
                report_summary_gross: "TOTAL OMSET KOTOR:",
                report_footer_auto: "Dicetak secara otomatis dari Sistem",
                admin_prod_list_title: "Daftar Produk Aktif (Atur Urutan & Edit)",
                admin_prod_add_btn: "Tambah Produk Baru",
                admin_prod_col_no: "No",
                admin_prod_col_img: "Gambar",
                admin_prod_col_name: "Produk",
                admin_prod_col_price: "Harga Jual",
                admin_prod_col_orig: "Harga Coret",
                admin_prod_col_var: "Varian",
                admin_prod_col_act: "Aksi & Urutan",
                admin_prod_btn_edit: "Edit",
                admin_prod_btn_del: "Hapus",
                admin_curr_title: "Pengaturan Kurs & Mata Uang Display",
                admin_curr_active: "Mata Uang Aktif di App",
                admin_curr_rate: "Nilai Kurs (1 USD = berapa IDR?)",
                admin_curr_btn: "Terapkan Harga Global",
                gps_detecting: "Deteksi Lokasi GPS Akurat...",
                gps_swal_title: "Mencari Sinyal GPS Terkuat...",
                gps_swal_html: "Sistem sedang memindai satelit untuk mengunci lokasi <b>persis Anda saat ini</b>.<br><br><b class='text-red-600'>PENTING:</b> Pastikan fitur GPS/Lokasi HP Anda MENYALA dan Anda berada di tempat terbuka.",
                gps_locked_btn: "Lokasi Akurat Dikunci",
                gps_locked_title: "Lokasi Super Akurat Terkunci!",
                gps_locked_html: "Akurasi Radius: <b>±{acc} meter</b><br><br>{addr}",
                gps_failed_btn: "Gagal Ambil GPS (Isi Manual)",
                gps_failed_title: "Sinyal GPS Lemah/Mati",
                gps_failed_html: "<b>Tidak bisa mendapatkan lokasi terkini yang akurat.</b><br><br>Pastikan GPS HP menyala (mode Akurasi Tinggi) dan Anda tidak berada di ruangan tertutup.",
                gps_unsupported: "GPS Tidak Didukung Browser",
                admin_order_col_code: "Kode Order",
                admin_order_col_buyer: "Pembeli & Waktu",
                admin_order_col_method: "Metode & Ekspedisi",
                admin_order_col_total: "Total",
                admin_order_col_status: "Status",
                admin_order_col_update: "Ubah Status",
                admin_order_col_action: "Aksi / Cetak",
                admin_order_pay: "Bayar:",
                admin_order_courier: "Kurir:",
                admin_order_btn_del: "Hapus",
                admin_order_empty: "Belum ada pesanan masuk untuk filter ini.",
                admin_order_print_a4: "Cetak Nota A4 Warna",
                admin_order_print_thermal: "Cetak Struk Thermal",
                admin_order_proof_btn: "Lihat Bukti",
                admin_form_title_add: "Tambah / Post Produk Baru",
                admin_form_title_edit: "Edit Produk",
                admin_p_title_lbl: "Nama Produk",
                admin_p_title_ph: "Contoh: Sepatu Sneaker Pro",
                admin_p_price_lbl: "Harga Jual (Diskon) Aktual",
                admin_p_price_ph: "Contoh: 15 (untuk $15)",
                admin_p_orig_lbl: "Harga Asli (Harga Coret) - Opsional",
                admin_p_orig_ph: "Contoh: 20 (Biarkan kosong jika tidak ada diskon)",
                admin_p_cat_lbl: "Kategori",
                admin_p_badge_lbl: "Label Kustom (Badge)",
                admin_p_badge_ph: "Cth: Promo / Terlaris",
                admin_p_stock_lbl: "Sisa Stok",
                admin_p_stock_ph: "Cth: 5 (Isi 0 = Habis)",
                admin_p_rating_lbl: "Bintang (Rating)",
                admin_p_rating_ph: "Cth: 5.0",
                admin_p_sold_lbl: "Angka Terjual",
                admin_p_sold_ph: "Cth: 150",
                admin_p_main_imgs_lbl: "Foto Utama Produk (Bisa Tambah Banyak)",
                admin_p_main_imgs_sub: "URL atau Upload File Perangkat",
                admin_p_add_url_btn: "Tambah URL Foto",
                admin_p_upload_btn: "Upload Foto",
                admin_p_variants_lbl: "Sub-Varian / Spesifikasi Produk",
                admin_p_variants_sub: "Tambahkan varian beserta foto khusus dan harga berbeda",
                admin_p_add_variant_btn: "Tambah Varian",
                admin_p_desc_lbl: "Deskripsi Produk (Bebas Panjang - Auto Translate)",
                admin_p_desc_ph: "Tuliskan deskripsi lengkap produk...",
                admin_p_save_btn: "Simpan Produk",
                admin_p_update_btn: "Update Produk",
                admin_p_cancel_btn: "Batal / Tutup",
                admin_banner_title: "Atur Promo Banner Slider (Bebas Tambah Banyak Gambar)",
                admin_banner_tag_lbl: "Tag Promo Header",
                admin_banner_title_lbl: "Judul Banner",
                admin_banner_sub_lbl: "Sub-judul Banner",
                admin_banner_list_lbl: "Daftar Foto Banner Slider (Auto-Slide)",
                admin_banner_list_sub: "Paste URL gambar banner di sini atau upload dari HP/Laptop",
                admin_banner_save_btn: "Simpan Banner Slider ke Database",
                admin_social_header: "Pengaturan Logo, Brand, Tema Warna, Metode Pembayaran (dengan QR Code) & Kurir",
                admin_social_brand_name: "Nama Toko / Loja (Tampil di Header & Nota)",
                admin_social_pay_title: "Métodu Pagamentu (Selu) & QR Code Scan Payment",
                admin_social_pay_sub: "Tambah nama bank/metode beserta Link Gambar / Upload QR Code Scan Pembayaran",
                admin_social_pay_add_btn: "Tambah Metode & QR",
                admin_social_pay_method_num: "Metode Pembayaran #",
                admin_btn_delete: "Hapus",
                admin_social_pay_name_lbl: "Nama Bank / Metode",
                admin_social_pay_name_ph: "Contoh: 🏦 Bank BNCTL / Mandiri / MOSAN",
                admin_social_pay_qr_lbl: "Link Foto QR Code Scan",
                admin_btn_upload: "Upload Foto",
                admin_social_pay_qr_ph: "https://... (Paste URL Foto QR)",
                admin_social_pay_qr_preview: "Preview QR Scan:",
                admin_social_pay_qr_empty: "Belum ada QR Code (Sistem tidak akan meminta bukti transfer jika QR kosong)",
                admin_social_exp_title: "Pilihan Ekspedisi / Kurir Pengiriman",
                admin_social_exp_sub: "Tambah, edit atau hapus pilihan kurir yang dapat dipilih pembeli",
                admin_social_exp_add_btn: "+ Tambah Kurir",
                admin_social_exp_ph: "Contoh: 🛵 Kurir Toko (Area Dili)",
                admin_social_theme_title: "Warna Tema Utama Sistem (Berubah Real-Time untuk Kliante & Admin)",
                admin_social_theme_preset: "Pilihan Preset Warna Cepat:",
                admin_social_logo_title: "Logo Gambar Loja (Tampil di Header Website & Nota)",
                admin_social_logo_ph: "https://... (URL Logo Gambar)",
                admin_social_logo_upload_btn: "Upload Logo",
                admin_social_logo_preview: "Preview Logo:",
                admin_social_logo_empty: "Belum ada logo terpasang (Menggunakan ikon default)",
                admin_social_compress_title: "Kualitas & Resolusi Gambar Upload (Optimasi Loading Sistem)",
                admin_social_compress_sub: "Sistem akan mengompres otomatis gambar produk, varian, dan banner yang Anda upload.",
                admin_comp_low: "Kecil (Resolusi Rendah - Sangat Cepat, Hemat Database)",
                admin_comp_med: "Sedang (Resolusi Menengah - Seimbang Kualitas & Loading)",
                admin_comp_high: "Penuh (Resolusi Asli - Detail Tinggi)",
                admin_social_copy_lbl: "Teks Copyright Footer & Badan Hukum",
                admin_social_crafted_lbl: "Teks System Crafted (Kredit Developer)",
                admin_social_wa_lbl: "Link WhatsApp",
                admin_social_fb_lbl: "Link Facebook",
                admin_social_ig_lbl: "Link Instagram",
                admin_social_yt_lbl: "Link YouTube",
                admin_social_tiktok_lbl: "Link TikTok",
                admin_social_web_lbl: "Link Website (URL)",
                admin_social_email_lbl: "Email Kontak (mailto:)",
                admin_social_phone_lbl: "No. Telepon Kontak (tel:)",
                admin_social_map_lbl: "Link Lokasi Peta (Google Maps)",
                admin_social_gdrive_lbl: "Link Google Drive (File / Katalog PDF)",
                admin_social_save_btn: "Simpan Brand, Pembayaran, QR Code, Kurir & Sosmed",
                admin_logged_in_as: "Logged in as:",
                admin_logout_btn: "Logout",
                stock_left: "Sisa Stok: ",
                stock_empty: "Stok Kosong (Habis)",
                stock_empty_msg: "Maaf, barang ini stoknya sedang kosong (Habis terjual).",
                wa_inq_greeting: "Halo {brand}, saya ingin bertanya tentang produk ini:",
                wa_inq_cat: "Kategori",
                wa_inq_price: "Harga",
                wa_inq_var: "Varian/Spesifikasi",
                wa_inq_loc: "Nama Lokasi / Alamat",
                wa_inq_route: "Rute Maps",
                wa_inq_link: "Link Produk",
                wa_inq_closing: "Mohon berikan informasi lengkap. Terima kasih!",
                wa_co_header: "PESANAN BARU (CHECKOUT)",
                wa_co_code: "KODE PESANAN",
                wa_co_name: "Nama",
                wa_co_addr: "Alamat",
                wa_co_pay: "Pembayaran",
                wa_co_proof: "Bukti Pembayaran",
                wa_co_attached: "Terlampir",
                wa_co_courier: "Ekspedisi / Kurir",
                wa_co_items: "RINCIAN BARANG",
                wa_co_qty: "Qty",
                wa_co_total: "TOTAL PESANAN",
                wa_co_track: "Link Live Tracking Pesanan",
                wa_co_note: "CATATAN",
                wa_co_note_msg: "Bukti pembayaran juga dikirim di chat ini.",
                wa_co_closing: "Terima kasih banyak! (Dari Web App)",
                copy_price: "Harga",
                copy_detail: "Lihat Detail / Beli Sekarang",
                swal_copy_success: "Link Terkopi!",
                swal_copy_success_msg: "Tautan & info produk berhasil disalin, siap dipaste di WhatsApp/FB.",
                swal_cart_empty: "Keranjang Kosong",
                swal_cart_empty_msg: "Silakan pilih produk terlebih dahulu!",
                swal_data_incomplete: "Data Tidak Lengkap",
                swal_data_incomplete_msg: "Isi Nama dan Alamat Lengkap Anda!",
                swal_proof_req: "Bukti Pembayaran Wajib",
                swal_process_pay: "Memproses Pembayaran...",
                swal_process_pay_msg: "Mengkompresi dan menyimpan foto bukti transfer...",
                swal_order_success: "Pesanan Berhasil Dicatat!",
                swal_order_success_msg: "Kode Pesanan Anda: {code}. Silakan kirim pesan & lampirkan foto bukti pembayaran di WhatsApp.",
                swal_btn_send_wa: "Kirim via WhatsApp",
                swal_add_cart: "Berhasil Ditambahkan!",
                swal_add_cart_msg: "{title} ({var}) masuk ke keranjang."
            },
            en: {
                meta_title: "Serprima - Smart & Fast Shopping",
                meta_desc: "Find various dream products with the best offers and lowest prices.",
                sold_label: "Sold",
                admin_p_search_ph: "Smart product search (Name, Category, Variant, ID, Price)...",
                admin_p_search_count: "Found:",
                admin_cat_title: "Product Categories (Add & Reorder)",
                admin_cat_sub: "Modify, add, or reorder displayed product categories.",
                admin_cat_add_btn: "Add Category",
                splash_welcome: "Welcome to",
                nav_home: "Home",
                nav_track: "Track Order",
                nav_cart: "Cart",
                nav_admin: "Admin Panel",
                search_placeholder: "Search products here...",
                banner_tag: "TODAY'S PROMO",
                banner_title: "Shop Easy, Fast & 100% Safe",
                banner_sub: "Original & High Quality Products",
                banner_btn_shop: "Shop Now",
                banner_btn_track: "Order Status",
                catalog_title: "Product Catalog",
                refresh_btn: "Refresh",
                cat_all: "All",
                cat_moda: "Fashion",
                cat_elektronika: "Electronics",
                cat_digital: "Digital Products",
                cat_home: "Home & Living",
                cat_accessories: "Accessories",
                new_arrival: "New Arrival",
                select_variant: "View Main Photos / Select Variant",
                desc_label: "Product Description",
                ask_wa: "Ask via WA",
                add_cart: "+ Add to Cart",
                empty_category: "No products available in this category.",
                loading_products: "Loading product data...",
                cart_title: "Shopping Cart",
                total_order: "Total Order:",
                get_gps: "Get My Location (GPS Dili Route)",
                name_placeholder: "Full Name",
                address_placeholder: "Full Address (House / Dili)",
                pay_method_label: "Payment Method",
                scan_qr_label: "Scan QR Code for Payment (Pay First)",
                upload_proof_label: "Upload Payment / Transfer Proof Photo",
                proof_required_warn: "Please upload your payment proof photo first!",
                courier_label: "Select Courier",
                btn_checkout: "Order via WhatsApp (Direct Checkout)",
                track_title: "Track Order (Live Tracking)",
                track_placeholder: "Order Code (#SERP-...)",
                search_status: "Search Status",
                order_code_lbl: "Order Code:",
                client_name_lbl: "Buyer Name:",
                curr_status_lbl: "Current Status:",
                step_received: "Received",
                step_process: "Processing",
                step_shipped: "Shipped",
                step_arrived: "Arrived",
                print_a4: "Color A4 Invoice",
                print_thermal: "Thermal Receipt",
                live_map_route: "Live Delivery Route Map (Dili)",
                map_sub: "Showing delivery route from Serprima Dili Center to buyer location",
                track_empty_prompt: "Type your Order Code to view status & live delivery route.",
                admin_panel_title: "Serprima Admin Panel",
                admin_login_locked: "Admin Access Locked",
                admin_login_sub: "Enter ID and Password to manage the system.",
                admin_id_lbl: "Admin ID",
                admin_id_ph: "Enter Admin ID",
                admin_pass_lbl: "Admin Password",
                admin_login_btn: "Login Dashboard",
                forgot_pass_btn: "Forgot Password? (Master Reset)",
                master_reset_title: "Master Password Reset",
                master_reset_sub: "Enter Master ID & Master Password Authentication.",
                master_id_lbl: "Master ID",
                master_pass_lbl: "Master Password",
                new_admin_id_lbl: "New Admin ID",
                new_admin_pass_lbl: "New Admin Password",
                master_reset_btn: "Verify & Reset Password",
                back_login_btn: "Back to Admin Login",
                admin_tab_products: "Post Products & Variants",
                admin_tab_orders: "Order Data",
                admin_tab_currency: "Currency Rate",
                admin_tab_banner: "Manage Banner Slider",
                admin_tab_social: "Logo, Brand, Payment & Courier",
                admin_orders_title: "Incoming Orders & Sales Report",
                admin_btn_print_report: "Print Report",
                admin_filter_label: "Filter:",
                admin_filter_all: "All",
                admin_filter_today: "Today",
                admin_filter_week: "This Week",
                admin_filter_month: "This Month",
                admin_filter_year: "This Year",
                admin_filter_custom: "Custom Calendar",
                admin_date_from: "From Date:",
                admin_date_to: "To Date:",
                admin_btn_apply_date: "Apply Dates",
                report_title: "SALES REPORT",
                report_period: "Report Period:",
                report_printed: "Printed on:",
                report_col_no: "No",
                report_col_date: "Date",
                report_col_code: "Order Code",
                report_col_customer: "Customer & Info",
                report_col_status: "Status",
                report_col_total: "Total Purchase",
                report_summary_count: "Total Orders in this Report:",
                report_summary_transaction: "Transactions",
                report_summary_gross: "TOTAL GROSS REVENUE:",
                report_footer_auto: "Printed automatically from the System",
                admin_prod_list_title: "Active Product List (Sort & Edit)",
                admin_prod_add_btn: "Add New Product",
                admin_prod_col_no: "No",
                admin_prod_col_img: "Image",
                admin_prod_col_name: "Product",
                admin_prod_col_price: "Sale Price",
                admin_prod_col_orig: "Original Price",
                admin_prod_col_var: "Variant",
                admin_prod_col_act: "Action & Sort",
                admin_prod_btn_edit: "Edit",
                admin_prod_btn_del: "Delete",
                admin_curr_title: "Exchange Rate & Currency Display Settings",
                admin_curr_active: "Active Currency in App",
                admin_curr_rate: "Exchange Rate (1 USD = how many IDR?)",
                admin_curr_btn: "Apply Global Price",
                gps_detecting: "Detecting Accurate GPS...",
                gps_swal_title: "Searching for Strong GPS Signal...",
                gps_swal_html: "The system is scanning satellites to lock your <b>exact current location</b>.<br><br><b class='text-red-600'>IMPORTANT:</b> Ensure your device's GPS/Location is ON and you are in an open area.",
                gps_locked_btn: "Accurate Location Locked",
                gps_locked_title: "Super Accurate Location Locked!",
                gps_locked_html: "Accuracy Radius: <b>±{acc} meters</b><br><br>{addr}",
                gps_failed_btn: "Failed to Get GPS (Manual Input)",
                gps_failed_title: "Weak/Disabled GPS Signal",
                gps_failed_html: "<b>Cannot get accurate current location.</b><br><br>Please ensure your device GPS is turned on (High Accuracy mode) and you are not indoors.",
                gps_unsupported: "GPS Not Supported by Browser",
                admin_order_col_code: "Order Code",
                admin_order_col_buyer: "Buyer & Time",
                admin_order_col_method: "Method & Courier",
                admin_order_col_total: "Total",
                admin_order_col_status: "Status",
                admin_order_col_update: "Update Status",
                admin_order_col_action: "Action / Print",
                admin_order_pay: "Pay:",
                admin_order_courier: "Courier:",
                admin_order_btn_del: "Delete",
                admin_order_empty: "No orders found for this filter.",
                admin_order_print_a4: "Print Color A4",
                admin_order_print_thermal: "Print Thermal",
                admin_order_proof_btn: "View Proof",
                admin_form_title_add: "Add / Post New Product",
                admin_form_title_edit: "Edit Product",
                admin_p_title_lbl: "Product Name",
                admin_p_title_ph: "Example: Sneaker Pro Shoes",
                admin_p_price_lbl: "Actual Sale Price",
                admin_p_price_ph: "Example: 15 (for $15)",
                admin_p_orig_lbl: "Original Price (Strikethrough) - Optional",
                admin_p_orig_ph: "Example: 20 (Leave blank if no discount)",
                admin_p_cat_lbl: "Category",
                admin_p_badge_lbl: "Custom Badge Label",
                admin_p_badge_ph: "Ex: Promo / Best Seller",
                admin_p_stock_lbl: "Stock Left",
                admin_p_stock_ph: "Ex: 5 (0 = Out of stock)",
                admin_p_rating_lbl: "Rating Stars",
                admin_p_rating_ph: "Ex: 5.0",
                admin_p_sold_lbl: "Sold Count",
                admin_p_sold_ph: "Ex: 150",
                admin_p_main_imgs_lbl: "Main Product Photos (Can add multiple)",
                admin_p_main_imgs_sub: "URL or Device File Upload",
                admin_p_add_url_btn: "Add Photo URL",
                admin_p_upload_btn: "Upload Photo",
                admin_p_variants_lbl: "Sub-Variants / Specifications",
                admin_p_variants_sub: "Add variants with specific photos and different prices",
                admin_p_add_variant_btn: "Add Variant",
                admin_p_desc_lbl: "Product Description",
                admin_p_desc_ph: "Write full product description...",
                admin_p_save_btn: "Save Product",
                admin_p_update_btn: "Update Product",
                admin_p_cancel_btn: "Cancel / Close",
                admin_banner_title: "Manage Banner Slider",
                admin_banner_tag_lbl: "Header Promo Tag",
                admin_banner_title_lbl: "Banner Title",
                admin_banner_sub_lbl: "Banner Subtitle",
                admin_banner_list_lbl: "Banner Slider Photos List (Auto-Slide)",
                admin_banner_list_sub: "Paste banner image URL here or upload from phone/laptop",
                admin_banner_save_btn: "Save Banner Slider to Database",
                admin_social_header: "Logo, Brand, Theme Color, Payment Methods (with QR Code) & Courier Settings",
                admin_social_brand_name: "Store Name (Displayed on Header & Receipt)",
                admin_social_pay_title: "Payment Methods & QR Code Scan Payment",
                admin_social_pay_sub: "Add bank/method name along with Image Link / Upload Payment QR Code",
                admin_social_pay_add_btn: "Add Method & QR",
                admin_social_pay_method_num: "Payment Method #",
                admin_btn_delete: "Delete",
                admin_social_pay_name_lbl: "Bank / Method Name",
                admin_social_pay_name_ph: "Example: 🏦 BNCTL / Mandiri / Paypal",
                admin_social_pay_qr_lbl: "QR Code Scan Image Link",
                admin_btn_upload: "Upload Photo",
                admin_social_pay_qr_ph: "https://... (Paste QR Photo URL)",
                admin_social_pay_qr_preview: "QR Scan Preview:",
                admin_social_pay_qr_empty: "No QR Code yet (System won't ask for transfer proof if QR is empty)",
                admin_social_exp_title: "Expedition / Shipping Courier Options",
                admin_social_exp_sub: "Add, edit or delete courier options available to buyers",
                admin_social_exp_add_btn: "+ Add Courier",
                admin_social_exp_ph: "Example: 🛵 Store Courier (Dili Area)",
                admin_social_theme_title: "Main System Theme Color (Real-Time changes for Client & Admin)",
                admin_social_theme_preset: "Quick Color Preset Options:",
                admin_social_logo_title: "Store Image Logo (Displayed on Website Header & Receipt)",
                admin_social_logo_ph: "https://... (Logo Image URL)",
                admin_social_logo_upload_btn: "Upload Logo",
                admin_social_logo_preview: "Logo Preview:",
                admin_social_logo_empty: "No logo installed yet (Using default icon)",
                admin_social_compress_title: "Upload Image Quality & Resolution (System Loading Optimization)",
                admin_social_compress_sub: "The system will automatically compress product, variant, and banner images you upload.",
                admin_comp_low: "Small (Low Res - Very Fast, Database Saver)",
                admin_comp_med: "Medium (Medium Res - Balanced Quality & Loading)",
                admin_comp_high: "Full (Original Res - High Detail)",
                admin_social_copy_lbl: "Footer Copyright & Legal Entity Text",
                admin_social_crafted_lbl: "System Crafted Text (Developer Credit)",
                admin_social_wa_lbl: "WhatsApp Link",
                admin_social_fb_lbl: "Facebook Link",
                admin_social_ig_lbl: "Instagram Link",
                admin_social_yt_lbl: "YouTube Link",
                admin_social_tiktok_lbl: "TikTok Link",
                admin_social_web_lbl: "Website Link (URL)",
                admin_social_email_lbl: "Contact Email (mailto:)",
                admin_social_phone_lbl: "Contact Phone No. (tel:)",
                admin_social_map_lbl: "Map Location Link (Google Maps)",
                admin_social_gdrive_lbl: "Google Drive Link (File / PDF Catalog)",
                admin_social_save_btn: "Save Brand, Payment, QR Code, Courier & Socials",
                admin_logged_in_as: "Logged in as:",
                admin_logout_btn: "Logout",
                stock_left: "Stock Left: ",
                stock_empty: "Out of Stock",
                stock_empty_msg: "Sorry, this item is currently out of stock.",
                wa_inq_greeting: "Hello {brand}, I want to ask about this product:",
                wa_inq_cat: "Category",
                wa_inq_price: "Price",
                wa_inq_var: "Variant/Spec",
                wa_inq_loc: "Location/Address",
                wa_inq_route: "Maps Route",
                wa_inq_link: "Product Link",
                wa_inq_closing: "Please provide more information. Thank you!",
                wa_co_header: "NEW ORDER (CHECKOUT)",
                wa_co_code: "ORDER CODE",
                wa_co_name: "Name",
                wa_co_addr: "Address",
                wa_co_pay: "Payment Method",
                wa_co_proof: "Payment Proof",
                wa_co_attached: "Attached",
                wa_co_courier: "Courier/Shipping",
                wa_co_items: "ORDER ITEMS",
                wa_co_qty: "Qty",
                wa_co_total: "TOTAL ORDER",
                wa_co_track: "Live Tracking Link",
                wa_co_note: "NOTE",
                wa_co_note_msg: "Payment proof is also sent in this chat.",
                wa_co_closing: "Thank you very much! (From Web App)",
                copy_price: "Price",
                copy_detail: "View Detail / Buy Now",
                swal_copy_success: "Link Copied!",
                swal_copy_success_msg: "Product link & info successfully copied, ready to paste on WhatsApp/FB.",
                swal_cart_empty: "Cart is Empty",
                swal_cart_empty_msg: "Please select a product first!",
                swal_data_incomplete: "Incomplete Data",
                swal_data_incomplete_msg: "Please fill in your Full Name and Address!",
                swal_proof_req: "Payment Proof Required",
                swal_process_pay: "Processing Payment...",
                swal_process_pay_msg: "Compressing and saving payment proof photo...",
                swal_order_success: "Order Successfully Recorded!",
                swal_order_success_msg: "Your Order Code: {code}. Please send a message & attach payment proof on WhatsApp.",
                swal_btn_send_wa: "Send via WhatsApp",
                swal_add_cart: "Added to Cart!",
                swal_add_cart_msg: "{title} ({var}) has been added to cart."
            },
            pt: {
                meta_title: "Serprima - Compras Inteligentes e Rápidas",
                meta_desc: "Encontre vários produtos de sonho com as melhores ofertas e os preços mais baixos.",
                sold_label: "Vendidos",
                admin_p_search_ph: "Pesquisa inteligente (Nome, Categoria, Variante, ID, Preço)...",
                admin_p_search_count: "Encontrados:",
                admin_cat_title: "Categorias de Produtos (Adicionar e Reordenar)",
                admin_cat_sub: "Modifique, adicione ou reordene as categorias de produtos exibidas.",
                admin_cat_add_btn: "Adicionar Categoria",
                splash_welcome: "Bem-vindo ao",
                nav_home: "Início",
                nav_track: "Rastrear",
                nav_cart: "Carrinho",
                nav_admin: "Painel Admin",
                search_placeholder: "Pesquisar produtos...",
                banner_tag: "PROMOÇÃO DE HOJE",
                banner_title: "Compre Fácil, Rápido e 100% Seguro",
                banner_sub: "Produtos Originais e de Alta Qualidade",
                banner_btn_shop: "Comprar Agora",
                banner_btn_track: "Estado do Pedido",
                catalog_title: "Catálogo de Produtos",
                refresh_btn: "Atualizar",
                cat_all: "Todos",
                cat_moda: "Moda",
                cat_elektronika: "Eletrónicos",
                cat_digital: "Produtos Digitais",
                cat_home: "Casa e Lar",
                cat_accessories: "Acessórios",
                new_arrival: "Novo Produto",
                select_variant: "Ver Fotos Principais / Selecionar Variante",
                desc_label: "Descrição do Produto",
                ask_wa: "Perguntar no WA",
                add_cart: "+ Adicionar ao Carrinho",
                empty_category: "Não há produtos nesta categoria.",
                loading_products: "A carregar produtos...",
                cart_title: "Carrinho de Compras",
                total_order: "Total do Pedido:",
                get_gps: "Obter Minha Localização (GPS Dili)",
                name_placeholder: "Nome Completo",
                address_placeholder: "Endereço Completo (Casa / Dili)",
                pay_method_label: "Método de Pagamento",
                scan_qr_label: "Digitalize o Código QR para Pagamento",
                upload_proof_label: "Anexar Foto do Comprovativo de Pagamento",
                proof_required_warn: "Por favor, anexe a foto do comprovativo de pagamento primeiro!",
                courier_label: "Selecionar Transportadora",
                btn_checkout: "Encomendar via WhatsApp (Direct Checkout)",
                track_title: "Rastrear Pedido (Ao Vivo)",
                track_placeholder: "Código do Pedido (#SERP-...)",
                search_status: "Buscar Estado",
                order_code_lbl: "Código do Pedido:",
                client_name_lbl: "Nome do Cliente:",
                curr_status_lbl: "Estado Atual:",
                step_received: "Recebido",
                step_process: "Em Processamento",
                step_shipped: "Enviado",
                step_arrived: "Entregue",
                print_a4: "Fatura A4 Colorida",
                print_thermal: "Talão Térmico POS",
                live_map_route: "Mapa de Rota de Entrega (Dili)",
                map_sub: "Mostrando rota de entrega do Centro Serprima Dili para o comprador",
                track_empty_prompt: "Digite o código do seu pedido para ver o estado e a rota de entrega em direto.",
                admin_panel_title: "Painel de Admin Serprima",
                admin_login_locked: "Acesso Restrito do Admin",
                admin_login_sub: "Insira o ID e a Palavra-passe para gerir o sistema.",
                admin_id_lbl: "ID do Admin",
                admin_id_ph: "Insira o ID do Admin",
                admin_pass_lbl: "Palavra-passe do Admin",
                admin_login_btn: "Iniciar Sessão",
                forgot_pass_btn: "Esqueceu a Palavra-passe? (Master Reset)",
                master_reset_title: "Master Reset da Palavra-passe",
                master_reset_sub: "Insira o ID Master e a Palavra-passe Master.",
                master_id_lbl: "ID Master",
                master_pass_lbl: "Palavra-passe Master",
                new_admin_id_lbl: "Novo ID do Admin",
                new_admin_pass_lbl: "Nova Palavra-passe do Admin",
                master_reset_btn: "Verificar e Redefinir",
                back_login_btn: "Voltar ao Login do Admin",
                admin_tab_products: "Postar Produtos e Variantes",
                admin_tab_orders: "Dados de Pedidos",
                admin_tab_currency: "Taxa de Câmbio",
                admin_tab_banner: "Gerir Banner Slider",
                admin_tab_social: "Logo, Marca, Pagamento e Correio",
                admin_orders_title: "Pedidos Recebidos e Relatório de Vendas",
                admin_btn_print_report: "Imprimir Relatório",
                admin_filter_label: "Filtro:",
                admin_filter_all: "Todos",
                admin_filter_today: "Hoje",
                admin_filter_week: "Esta Semana",
                admin_filter_month: "Este Mês",
                admin_filter_year: "Este Ano",
                admin_filter_custom: "Escolher Calendário",
                admin_date_from: "De Data:",
                admin_date_to: "Até Data:",
                admin_btn_apply_date: "Aplicar Datas",
                report_title: "RELATÓRIO DE VENDAS",
                report_period: "Período do Relatório:",
                report_printed: "Impresso em:",
                report_col_no: "Nº",
                report_col_date: "Data",
                report_col_code: "Código do Pedido",
                report_col_customer: "Cliente e Info",
                report_col_status: "Estado",
                report_col_total: "Total de Compra",
                report_summary_count: "Total de Pedidos neste Relatório:",
                report_summary_transaction: "Transações",
                report_summary_gross: "RECEITA BRUTA TOTAL:",
                report_footer_auto: "Impresso automaticamente a partir do Sistema",
                admin_prod_list_title: "Lista de Produtos Ativos (Ordenar e Editar)",
                admin_prod_add_btn: "Adicionar Novo Produto",
                admin_prod_col_no: "Nº",
                admin_prod_col_img: "Imagem",
                admin_prod_col_name: "Produto",
                admin_prod_col_price: "Preço Venda",
                admin_prod_col_orig: "Preço Orig.",
                admin_prod_col_var: "Variante",
                admin_prod_col_act: "Ação e Ordem",
                admin_prod_btn_edit: "Editar",
                admin_prod_btn_del: "Eliminar",
                admin_curr_title: "Configurações de Câmbio e Moeda",
                admin_curr_active: "Moeda Ativa na App",
                admin_curr_rate: "Taxa de Câmbio (1 USD = quantos IDR?)",
                admin_curr_btn: "Aplicar Preço Global",
                gps_detecting: "A detetar GPS exato...",
                gps_swal_title: "A procurar sinal GPS forte...",
                gps_swal_html: "O sistema está a verificar satélites para bloquear a sua <b>localização exata</b>.<br><br><b class='text-red-600'>IMPORTANTE:</b> Certifique-se de que o GPS/Localização do dispositivo está LIGADO e está numa área aberta.",
                gps_locked_btn: "Localização Exata Bloqueada",
                gps_locked_title: "Localização Super Exata Bloqueada!",
                gps_locked_html: "Raio de Precisão: <b>±{acc} metros</b><br><br>{addr}",
                gps_failed_btn: "Falha ao Obter GPS (Entrada Manual)",
                gps_failed_title: "Sinal GPS Fraco/Desligado",
                gps_failed_html: "<b>Não é possível obter a localização atual exata.</b><br><br>Certifique-se de que o GPS do dispositivo está ligado e que não está num espaço fechado.",
                gps_unsupported: "GPS não suportado pelo Navegador",
                admin_order_col_code: "Código Pedido",
                admin_order_col_buyer: "Comprador & Hora",
                admin_order_col_method: "Método & Correio",
                admin_order_col_total: "Total",
                admin_order_col_status: "Estado",
                admin_order_col_update: "Mudar Estado",
                admin_order_col_action: "Ação / Imprimir",
                admin_order_pay: "Pagam.:",
                admin_order_courier: "Transp.:",
                admin_order_btn_del: "Eliminar",
                admin_order_empty: "Nenhum pedido encontrado para este filtro.",
                admin_order_print_a4: "Imprimir A4 Colorido",
                admin_order_print_thermal: "Imprimir Térmico",
                admin_order_proof_btn: "Ver Comprovativo",
                admin_form_title_add: "Adicionar / Publicar Novo Produto",
                admin_form_title_edit: "Editar Produto",
                admin_p_title_lbl: "Nome do Produto",
                admin_p_title_ph: "Exemplo: Sapatilhas Sneaker Pro",
                admin_p_price_lbl: "Preço de Venda Atual",
                admin_p_price_ph: "Exemplo: 15 (para $15)",
                admin_p_orig_lbl: "Preço Original (Riscado) - Opcional",
                admin_p_orig_ph: "Exemplo: 20 (Deixe em branco se sem desconto)",
                admin_p_cat_lbl: "Categoria",
                admin_p_badge_lbl: "Etiqueta Personalizada (Badge)",
                admin_p_badge_ph: "Ex: Promoção / Mais Vendido",
                admin_p_stock_lbl: "Stock Restante",
                admin_p_stock_ph: "Ex: 5 (0 = Esgotado)",
                admin_p_rating_lbl: "Estrelas de Classificação",
                admin_p_rating_ph: "Ex: 5.0",
                admin_p_sold_lbl: "Quantidade Vendida",
                admin_p_sold_ph: "Ex: 150",
                admin_p_main_imgs_lbl: "Fotos Principais do Produto (Múltiplas)",
                admin_p_main_imgs_sub: "URL ou Carregamento de Ficheiro",
                admin_p_add_url_btn: "Adicionar URL da Foto",
                admin_p_upload_btn: "Carregar Foto",
                admin_p_variants_lbl: "Sub-Variantes / Especificações",
                admin_p_variants_sub: "Adicione variantes com fotos específicas e preços diferentes",
                admin_p_add_variant_btn: "Adicionar Variante",
                admin_p_desc_lbl: "Descrição do Produto",
                admin_p_desc_ph: "Escreva a descrição completa do produto...",
                admin_p_save_btn: "Guardar Produto",
                admin_p_update_btn: "Atualizar Produto",
                admin_p_cancel_btn: "Cancelar / Fechar",
                admin_banner_title: "Gerir Banner Slider",
                admin_banner_tag_lbl: "Tag Promoção do Cabeçalho",
                admin_banner_title_lbl: "Título do Banner",
                admin_banner_sub_lbl: "Subtítulo do Banner",
                admin_banner_list_lbl: "Lista de Fotos do Banner (Auto-Slide)",
                admin_banner_list_sub: "Cole a URL da imagem do banner aqui ou carregue do telemóvel/portátil",
                admin_banner_save_btn: "Guardar Banner Slider na Base de Dados",
                admin_social_header: "Configurações de Logotipo, Marca, Cor do Tema, Métodos de Pagamento (com QR Code) e Transportadora",
                admin_social_brand_name: "Nome da Loja (Exibido no Cabeçalho e Recibo)",
                admin_social_pay_title: "Métodos de Pagamento e Pagamento por Código QR",
                admin_social_pay_sub: "Adicione o nome do banco/método com Link da Imagem / Upload do Código QR",
                admin_social_pay_add_btn: "Adicionar Método e QR",
                admin_social_pay_method_num: "Método de Pagamento #",
                admin_btn_delete: "Eliminar",
                admin_social_pay_name_lbl: "Nome do Banco / Método",
                admin_social_pay_name_ph: "Exemplo: 🏦 Banco BNCTL / Paypal",
                admin_social_pay_qr_lbl: "Link da Imagem do Código QR",
                admin_btn_upload: "Enviar Foto",
                admin_social_pay_qr_ph: "https://... (Cole a URL da Foto QR)",
                admin_social_pay_qr_preview: "Visualização do QR:",
                admin_social_pay_qr_empty: "Nenhum código QR ainda (o sistema não solicitará comprovativo se o QR estiver vazio)",
                admin_social_exp_title: "Opções de Correio / Transportadora",
                admin_social_exp_sub: "Adicione, edite ou exclua opções de envio disponíveis para os compradores",
                admin_social_exp_add_btn: "+ Adic. Correio",
                admin_social_exp_ph: "Exemplo: 🛵 Correio da Loja (Área de Dili)",
                admin_social_theme_title: "Cor Principal do Tema do Sistema (Mudanças em Tempo Real)",
                admin_social_theme_preset: "Predefinições Rápidas de Cor:",
                admin_social_logo_title: "Logotipo da Loja (Exibido no Cabeçalho e Recibo)",
                admin_social_logo_ph: "https://... (URL da Imagem do Logotipo)",
                admin_social_logo_upload_btn: "Enviar Logotipo",
                admin_social_logo_preview: "Visualização do Logotipo:",
                admin_social_logo_empty: "Nenhum logotipo instalado (Usando ícone padrão)",
                admin_social_compress_title: "Qualidade e Resolução da Imagem (Otimização de Carregamento)",
                admin_social_compress_sub: "O sistema comprimirá automaticamente as imagens enviadas.",
                admin_comp_low: "Pequeno (Baixa Res. - Muito Rápido, Poupa Base de Dados)",
                admin_comp_med: "Médio (Res. Média - Equilíbrio de Qualidade)",
                admin_comp_high: "Total (Res. Original - Alto Detalhe)",
                admin_social_copy_lbl: "Texto de Copyright e Entidade Legal",
                admin_social_crafted_lbl: "Texto System Crafted (Crédito do Desenvolvedor)",
                admin_social_wa_lbl: "Link do WhatsApp",
                admin_social_fb_lbl: "Link do Facebook",
                admin_social_ig_lbl: "Link do Instagram",
                admin_social_yt_lbl: "Link do YouTube",
                admin_social_tiktok_lbl: "Link do TikTok",
                admin_social_web_lbl: "Link do Site (URL)",
                admin_social_email_lbl: "Email de Contacto (mailto:)",
                admin_social_phone_lbl: "Nº de Telefone (tel:)",
                admin_social_map_lbl: "Link do Mapa (Google Maps)",
                admin_social_gdrive_lbl: "Link do Google Drive (Ficheiro / Catálogo PDF)",
                admin_social_save_btn: "Guardar Marca, Pagamento, QR, Correio e Redes Sociais",
                admin_logged_in_as: "Sessão iniciada como:",
                admin_logout_btn: "Terminar Sessão",
                stock_left: "Stock Restante: ",
                stock_empty: "Sem Stock (Esgotado)",
                stock_empty_msg: "Desculpe, este item está esgotado no momento.",
                wa_inq_greeting: "Olá {brand}, quero perguntar sobre este produto:",
                wa_inq_cat: "Categoria",
                wa_inq_price: "Preço",
                wa_inq_var: "Variante/Espec",
                wa_inq_loc: "Local/Endereço",
                wa_inq_route: "Rota Maps",
                wa_inq_link: "Link do Produto",
                wa_inq_closing: "Por favor, forneça mais informações. Obrigado!",
                wa_co_header: "NOVO PEDIDO (CHECKOUT)",
                wa_co_code: "CÓDIGO DO PEDIDO",
                wa_co_name: "Nome",
                wa_co_addr: "Endereço",
                wa_co_pay: "Pagamento",
                wa_co_proof: "Comprovativo",
                wa_co_attached: "Anexado",
                wa_co_courier: "Transportadora",
                wa_co_items: "DETALHES DO PEDIDO",
                wa_co_qty: "Qtd",
                wa_co_total: "TOTAL DO PEDIDO",
                wa_co_track: "Link de Rastreio",
                wa_co_note: "NOTA",
                wa_co_note_msg: "O comprovativo também é enviado neste chat.",
                wa_co_closing: "Muito obrigado! (Do Web App)",
                copy_price: "Preço",
                copy_detail: "Ver Detalhes / Comprar Agora",
                swal_copy_success: "Link Copiado!",
                swal_copy_success_msg: "O link e as informações do produto foram copiados.",
                swal_cart_empty: "Carrinho Vazio",
                swal_cart_empty_msg: "Por favor, selecione um produto primeiro!",
                swal_data_incomplete: "Dados Incompletos",
                swal_data_incomplete_msg: "Preencha seu Nome e Endereço!",
                swal_proof_req: "Comprovativo Obrigatório",
                swal_process_pay: "A Processar Pagamento...",
                swal_process_pay_msg: "Comprimindo e guardando foto do comprovativo...",
                swal_order_success: "Pedido Registado com Sucesso!",
                swal_order_success_msg: "O seu Código de Pedido: {code}. Envie a mensagem e anexe o comprovativo no WhatsApp.",
                swal_btn_send_wa: "Enviar via WhatsApp",
                swal_add_cart: "Adicionado ao Carrinho!",
                swal_add_cart_msg: "{title} ({var}) foi adicionado ao carrinho."
            }
        };

        const categoryTranslationMap = {
            tl: {
                'all': 'Hotu',
                'Elektrónika': 'Elektrónika',
                'Moda': 'Moda',
                'Produtu Dijital': 'Produtu Dijital',
                'Uma Laran': 'Uma Laran',
                'Asesóriu': 'Asesóriu'
            },
            id: {
                'all': 'Semua',
                'Elektrónika': 'Elektronik',
                'Moda': 'Fashion',
                'Produtu Dijital': 'Produk Digital',
                'Uma Laran': 'Rumah Tangga',
                'Asesóriu': 'Aksesoris'
            },
            en: {
                'all': 'All',
                'Elektrónika': 'Electronics',
                'Moda': 'Fashion',
                'Produtu Dijital': 'Digital Products',
                'Uma Laran': 'Home & Living',
                'Asesóriu': 'Accessories'
            },
            pt: {
                'all': 'Todos',
                'Elektrónika': 'Eletrónicos',
                'Moda': 'Moda',
                'Produtu Dijital': 'Produtos Digitais',
                'Uma Laran': 'Casa e Lar',
                'Asesóriu': 'Acessórios'
            }
        };

        let dynamicCategoryTranslations = { tl: {}, id: {}, en: {}, pt: {} };
        let dynamicBadgeTranslations = { tl: {}, id: {}, en: {}, pt: {} };

        // Mesin Pre-Load Translasi Dinamis Kategori
        async function preloadCategoryTranslations(lang) {
            let allCategories = new Set();
            
            // Ambil semua kategori dari setting toko (untuk menu atas)
            if (shopSettings.categories) {
                shopSettings.categories.forEach(c => allCategories.add(c));
            }
            // Ambil kategori dari produk lama agar produk terdahulu tidak error
            if (globalProducts) {
                globalProducts.forEach(p => { if (p.category) allCategories.add(p.category) });
            }

            if (!dynamicCategoryTranslations[lang]) dynamicCategoryTranslations[lang] = {};
            const staticMap = categoryTranslationMap[lang] || {};

            for (const cat of allCategories) {
                // Lewati jika sudah ada di kamus statis atau sudah pernah ditranslate sebelumnya
                if (staticMap[cat]) continue;
                if (dynamicCategoryTranslations[lang][cat]) continue;

                try {
                    const translated = await translateUnlimitedText(cat, lang);
                    dynamicCategoryTranslations[lang][cat] = translated || cat;
                } catch (e) {
                    dynamicCategoryTranslations[lang][cat] = cat; // Fallback ke teks asli jika gagal
                }
            }
        }

        function getLocalizedCategoryName(categoryKey) {
            if (!categoryKey) return '';
            const langMap = categoryTranslationMap[currentLang] || categoryTranslationMap['tl'];
            
            // 1. Cek kamus statis bawaan
            if (langMap[categoryKey]) return langMap[categoryKey];
            
            // 2. Cek kamus dinamis (Auto-Translate hasil custom admin)
            if (dynamicCategoryTranslations[currentLang] && dynamicCategoryTranslations[currentLang][categoryKey]) {
                return dynamicCategoryTranslations[currentLang][categoryKey];
            }
            
            // 3. Kembalikan nama aslinya
            return categoryKey;
        }

        // Mesin Pre-Load Translasi Dinamis Label Kustom (Badge)
        async function preloadBadgeTranslations(lang) {
            let allBadges = new Set();
            if (globalProducts) {
                globalProducts.forEach(p => {
                    if (p.custom_badge && p.custom_badge.trim() !== '') {
                        allBadges.add(p.custom_badge.trim());
                    }
                });
            }

            if (!dynamicBadgeTranslations[lang]) dynamicBadgeTranslations[lang] = {};

            for (const badge of allBadges) {
                // Lewati jika sudah pernah ditranslate sebelumnya
                if (dynamicBadgeTranslations[lang][badge]) continue;
                
                try {
                    const translated = await translateUnlimitedText(badge, lang);
                    dynamicBadgeTranslations[lang][badge] = translated || badge;
                } catch (e) {
                    dynamicBadgeTranslations[lang][badge] = badge; // Fallback ke asli
                }
            }
        }

        function getLocalizedBadgeName(badgeText) {
            if (!badgeText || badgeText.trim() === '') return '';
            const key = badgeText.trim();
            if (dynamicBadgeTranslations[currentLang] && dynamicBadgeTranslations[currentLang][key]) {
                return dynamicBadgeTranslations[currentLang][key];
            }
            return key;
        }

        let clientLocationAddressName = '';

        function applyThemeColor(hexColor) {
            if (!hexColor || hexColor.trim() === '') hexColor = '#e53e3e';
            shopSettings.themeColor = hexColor;

            const hoverColor = adjustColorBrightness(hexColor, -18);
            const lightColor = hexToRgba(hexColor, 0.15);

            document.documentElement.style.setProperty('--theme-primary', hexColor);
            document.documentElement.style.setProperty('--theme-hover', hoverColor);
            document.documentElement.style.setProperty('--theme-light', lightColor);

            let styleTag = document.getElementById('dynamic-theme-css');
            if (!styleTag) {
                styleTag = document.createElement('style');
                styleTag.id = 'dynamic-theme-css';
                document.head.appendChild(styleTag);
            }

            styleTag.innerHTML = `
                :root {
                    --theme-primary: ${hexColor} !important;
                    --theme-hover: ${hoverColor} !important;
                    --theme-light: ${lightColor} !important;
                }
                .bg-serprima { background-color: ${hexColor} !important; }
                .hover\\:bg-serprima:hover { background-color: ${hoverColor} !important; }
                .text-serprima { color: ${hexColor} !important; }
                .hover\\:text-serprima:hover { color: ${hoverColor} !important; }
                .border-serprima { border-color: ${hexColor} !important; }
                .focus\\:ring-serprima:focus { --tw-ring-color: ${hexColor} !important; border-color: ${hexColor} !important; }
                .focus\\:border-serprima:focus { border-color: ${hexColor} !important; }
                .ring-serprima { --tw-ring-color: ${hexColor} !important; }
                ::selection { background-color: ${hexColor} !important; color: #ffffff !important; }
            `;

            const colorInput = document.getElementById('admin-theme-color-input');
            const colorHex = document.getElementById('admin-theme-color-hex');
            if (colorInput) colorInput.value = hexColor;
            if (colorHex) colorHex.innerText = hexColor.toUpperCase();

            if (leafletMapInstance) {
                leafletMapInstance.eachLayer(layer => {
                    if (layer instanceof L.Polyline && !(layer instanceof L.Polygon)) {
                        layer.setStyle({ color: hexColor });
                    }
                });
            }
        }

        function adjustColorBrightness(hex, percent) {
            let num = parseInt(hex.replace('#',''), 16);
            let amt = Math.round(2.55 * percent);
            let R = (num >> 16) + amt;
            let G = (num >> 8 & 0x00FF) + amt;
            let B = (num & 0x0000FF) + amt;
            return '#' + (0x1000000 + (R<255?R<0?0:R:255)*0x10000 + (G<255?G<0?0:G:255)*0x100 + (B<255?B<0?0:B:255)).toString(16).slice(1);
        }

        function hexToRgba(hex, alpha) {
            let num = parseInt(hex.replace('#',''), 16);
            let r = (num >> 16);
            let g = (num >> 8 & 0x00FF);
            let b = (num & 0x0000FF);
            return `rgba(${r}, ${g}, ${b}, ${alpha})`;
        }

        function previewAdminThemeColor(val) {
            applyThemeColor(val);
        }

        function handleOutOfStock() {
            const t = translations[currentLang] || translations['tl'];
            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    icon: 'error',
                    title: t.stock_empty || 'Stok Kosong',
                    text: t.stock_empty_msg || 'Barang ini stoknya sedang kosong.',
                    confirmButtonColor: '#e53e3e'
                });
            }
        }

        function setAdminThemeColorPreset(hex) {
            applyThemeColor(hex);
            const colorInput = document.getElementById('admin-theme-color-input');
            if (colorInput) colorInput.value = hex;
        }

        async function fetchAddressName(lat, lng) {
            try {
                const response = await fetch(`https://nominatim.openstreetmap.org/reverse?format=json&lat=${lat}&lon=${lng}`);
                if (response.ok) {
                    const data = await response.json();
                    if (data && data.display_name) {
                        clientLocationAddressName = data.display_name;
                        return data.display_name;
                    }
                }
            } catch (err) {
                console.warn("Reverse geocode fetch notice:", err);
            }
            return '';
        }

        function autoDetectClientLocation() {
            if ("geolocation" in navigator) {
                navigator.geolocation.getCurrentPosition(
                    async (position) => {
                        const lat = position.coords.latitude;
                        const lng = position.coords.longitude;
                        const gmapsUrl = `https://www.google.com/maps/dir/Dili,+Timor-Leste/${lat},${lng}`;
                        
                        const gpsInput = document.getElementById('buyer-gps-url');
                        if (gpsInput) gpsInput.value = gmapsUrl;

                        const latInput = document.getElementById('buyer-lat');
                        if (latInput) latInput.value = lat;

                        const lngInput = document.getElementById('buyer-lng');
                        if (lngInput) lngInput.value = lng;

                        await fetchAddressName(lat, lng);
                    },
                    (error) => {
                        console.log("Auto GPS info:", error ? error.message : "Not available");
                    },
                    { enableHighAccuracy: true, timeout: 6000, maximumAge: 0 }
                );
            }
        }

        async function translateUnlimitedText(text, targetLang) {
            if (!text || text.trim() === '') return '';

            let langCode = targetLang;
            if (langCode === 'tl' || langCode === 'tt') {
                langCode = 'tet';
            }
            if (langCode === 'id') return text; 

            // Memisahkan teks berdasarkan ENTER (baris baru) agar susunan paragraf asli tidak hancur
            const lines = text.split('\n');
            const translatedLines = [];

            for (const line of lines) {
                // Jika barisnya kosong (jarak enter paragraf), biarkan kosong dan lewati
                if (line.trim() === '') {
                    translatedLines.push(''); 
                    continue;
                }

                const MAX_CHUNK_LEN = 350;
                // Memisahkan kata HANYA berdasarkan spasi biasa, bukan enter
                const words = line.split(' '); 
                const chunks = [];
                let currentChunk = '';

                for (const word of words) {
                    if ((currentChunk + ' ' + word).length <= MAX_CHUNK_LEN) {
                        currentChunk = currentChunk ? currentChunk + ' ' + word : word;
                    } else {
                        if (currentChunk) chunks.push(currentChunk);
                        currentChunk = word;
                        while (currentChunk.length > MAX_CHUNK_LEN) {
                            chunks.push(currentChunk.substring(0, MAX_CHUNK_LEN));
                            currentChunk = currentChunk.substring(MAX_CHUNK_LEN);
                        }
                    }
                }
                if (currentChunk) chunks.push(currentChunk);

                let translatedParts = [];
                for (const chunk of chunks) {
                    try {
                        const url = `https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=${langCode}&dt=t&q=${encodeURIComponent(chunk)}`;
                        const response = await fetch(url);
                        if (response.ok) {
                            const data = await response.json();
                            if (data && data[0]) {
                                const translatedChunk = data[0].map(item => item[0]).join('');
                                translatedParts.push(translatedChunk);
                            } else {
                                translatedParts.push(chunk);
                            }
                        } else {
                            translatedParts.push(chunk);
                        }
                    } catch (err) {
                        console.warn("Translation chunk failed, fallback:", err);
                        translatedParts.push(chunk);
                    }
                }
                // Gabungkan hasil terjemahan per baris
                translatedLines.push(translatedParts.join(' '));
            }

            // Gabungkan seluruh baris kembali menggunakan ENTER (\n)
            return translatedLines.join('\n');
        }

        function formatPrice(amount) {
            const num = parseFloat(amount) || 0;
            if (currentCurrency === 'USD') {
                return '$ ' + num.toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
            } else {
                const idrVal = num * (exchangeRate || 15500);
                return 'Rp ' + Math.round(idrVal).toLocaleString('id-ID');
            }
        }

        // Fungsi Kalkulasi Persentase Diskon: ((Harga Asli - Harga Jual) / Harga Asli) * 100%
        function calculateDiscountPercentage(salePrice, originalPrice) {
            const sPrice = parseFloat(salePrice) || 0;
            const oPrice = parseFloat(originalPrice) || 0;
            if (oPrice <= 0 || oPrice <= sPrice) return 0;
            const discountAmount = oPrice - sPrice;
            return Math.round((discountAmount / oPrice) * 100);
        }

        async function renderHeroBanner() {
            const wrapper = document.getElementById('banner-slides-wrapper');
            const dotsContainer = document.getElementById('banner-dots-container');
            if (!wrapper || !dotsContainer) return;

            wrapper.innerHTML = '';
            dotsContainer.innerHTML = '';

            const t = translations[currentLang] || translations['tl'];

            if (bannerData.subtitle && bannerData.subtitle.includes('Genu')) {
                bannerData.subtitle = "Produtu sira ne'ebé auténtiku no ho kualidade aas";
            }

            let displayTag = bannerData.tag;
            let displayTitle = bannerData.title;
            let displaySub = bannerData.subtitle;

            const defaultTags = ["PROMO LORON NE'E NIAN", "PROMO HARI INI", "TODAY'S PROMO", "PROMOÇÃO DE HOJE"];
            const defaultTitles = ["Sosa Fasil, Lais no Seguru 100%", "Belanja Mudah, Cepat & Aman 100%", "Shop Easy, Fast & 100% Safe", "Compre Fácil, Rápido e 100% Seguro"];
            const defaultSubs = ["Produtu sira ne'ebé auténtiku no ho kualidade aas", "Produk Asli & Berkualitas Tinggi", "Original & High Quality Products", "Produtos Originais e de Alta Qualidade"];

            if (defaultTags.includes(bannerData.tag)) displayTag = t.banner_tag || bannerData.tag;
            else displayTag = await translateUnlimitedText(bannerData.tag, currentLang);

            if (defaultTitles.includes(bannerData.title)) displayTitle = t.banner_title || bannerData.title;
            else displayTitle = await translateUnlimitedText(bannerData.title, currentLang);

            if (defaultSubs.includes(bannerData.subtitle)) displaySub = t.banner_sub || bannerData.subtitle;
            else displaySub = await translateUnlimitedText(bannerData.subtitle, currentLang);

            const btnShopText = t.banner_btn_shop || "Sosa Agora";
            const btnTrackText = t.banner_btn_track || "Status Pedidu";

            const imgs = bannerData.images && bannerData.images.length > 0 
                ? bannerData.images 
                : ["https://images.unsplash.com/photo-1472851294608-062f824d29cc?w=800&auto=format&fit=crop&q=80"];

            imgs.forEach((imgUrl, idx) => {
                const slide = document.createElement('div');
                slide.className = `absolute inset-0 transition-opacity duration-700 ease-in-out flex items-center ${idx === currentBannerIndex ? 'opacity-100 z-10 pointer-events-auto' : 'opacity-0 z-0 pointer-events-none'}`;
                slide.innerHTML = `
                    <img src="${imgUrl}" 
                        onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';"
                        alt="Promo Banner" class="absolute inset-0 w-full h-full object-cover">
                    
                    <div class="absolute inset-0 bg-gradient-to-r from-black/85 via-black/60 to-transparent/20"></div>

                    <div class="relative z-10 p-6 sm:p-10 max-w-xl space-y-3 text-white">
                        <span class="bg-yellow-400 text-red-950 font-extrabold text-xs uppercase px-3 py-1 rounded-full shadow-sm inline-block">
                            ${displayTag}
                        </span>
                        <h1 class="text-2xl sm:text-4xl font-black leading-tight drop-shadow-md">
                            ${displayTitle}
                        </h1>
                        <p class="text-gray-200 text-xs sm:text-sm line-clamp-2 drop-shadow-sm font-medium">
                            ${displaySub}
                        </p>
                        <div class="flex flex-wrap gap-2.5 pt-2">
                            <button onclick="scrollToCatalog()" class="bg-white text-serprima hover:bg-gray-100 font-extrabold px-5 py-2.5 rounded-full shadow-lg transition text-xs cursor-pointer">
                                ${btnShopText}
                            </button>
                            <button onclick="openTrackingModal()" class="bg-black/40 hover:bg-black/60 border border-white/40 text-white font-semibold px-4 py-2.5 rounded-full backdrop-blur-sm transition text-xs flex items-center gap-1.5 cursor-pointer">
                                <i class="fa-solid fa-map-location-dot"></i> ${btnTrackText}
                            </button>
                        </div>
                    </div>
                `;
                wrapper.appendChild(slide);

                const dot = document.createElement('button');
                dot.className = `h-2 rounded-full transition-all cursor-pointer ${idx === currentBannerIndex ? 'w-6 bg-white' : 'w-2 bg-white/50 hover:bg-white/80'}`;
                dot.onclick = () => setBannerSlide(idx);
                dotsContainer.appendChild(dot);
            });

            startBannerAutoSlide();
        }

        function setBannerSlide(index) {
            const total = bannerData.images.length || 1;
            currentBannerIndex = (index + total) % total;
            renderHeroBanner();
        }

        function nextBannerSlide() {
            setBannerSlide(currentBannerIndex + 1);
        }

        function prevBannerSlide() {
            setBannerSlide(currentBannerIndex - 1);
        }

        function startBannerAutoSlide() {
            if (bannerTimer) clearInterval(bannerTimer);
            if (bannerData.images.length > 1) {
                bannerTimer = setInterval(() => {
                    nextBannerSlide();
                }, 4000);
            }
        }

        const DUMMY_PRODUCTS = [
            {
                id: 1,
                title: "Laptop Gaming Pro High Performance",
                price: 1000,
                original_price: 1250,
                category: "Elektrónika",
                image: "https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800&auto=format&fit=crop&q=80",
                description: "Laptop gaming performa tinggi dengan prosesor generasi terbaru dan kartu grafis canggih. Sangat cocok untuk editing video, rendering 3D, serta bermain game berat tanpa hambatan.",
                variantsData: [
                    { name: "RAM 16GB / SSD 512GB", price: 1000, image: "https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=800&auto=format&fit=crop&q=80" },
                    { name: "RAM 32GB / SSD 1TB", price: 1200, image: "https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?w=800&auto=format&fit=crop&q=80" }
                ],
                variants: "RAM 16GB / SSD 512GB, RAM 32GB / SSD 1TB",
                rating: 4.9,
                sold: 85
            },
            {
                id: 2,
                title: "Sapatu Desportu Kualidade (Sepatu Olahraga)",
                price: 30,
                original_price: 45,
                category: "Moda",
                image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=80",
                description: "Sepatu olahraga ringan, fleksibel, dan menggunakan bantalan sol udara yang sangat nyaman dipakai berlari sehari-hari maupun aktivitas fitness.",
                variantsData: [
                    { name: "Matan Rusu (Merah)", price: 30, image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=800&auto=format&fit=crop&q=80" },
                    { name: "Matan Pretu (Hitam)", price: 32, image: "https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=800&auto=format&fit=crop&q=80" }
                ],
                variants: "Matan Rusu (Merah), Matan Pretu (Hitam)",
                rating: 4.8,
                sold: 210
            }
        ];

        const DUMMY_ORDERS = [
            {
                id: 1,
                order_code: "#SERP-1001",
                buyer_name: "Maria da Silva",
                buyer_address: "Rua Avenida Portugal, Dili",
                gps_location: "https://www.google.com/maps/dir/Dili,+Timor-Leste/-8.556856,125.560314",
                buyer_lat: -8.556856,
                buyer_lng: 125.560314,
                payment_method: "BNCTL Bank Transfer",
                expedition: "Kurir Toko (Area Dili)",
                items: [{ title: "Laptop Gaming Pro", qty: 1, price: 1000, variant: "RAM 16GB / SSD 512GB" }],
                total_price: 1000,
                status: "Diproses",
                created_at: new Date().toISOString()
            }
        ];

        async function loadShopSettingsFromDB() {
            try {
                const savedLocal = localStorage.getItem('serprima_shop_settings');
                if (savedLocal) {
                    const parsed = JSON.parse(savedLocal);
                    shopSettings = { ...shopSettings, ...parsed };
                    if (!shopSettings.paymentMethods) {
                        shopSettings.paymentMethods = [
                            { name: "💵 COD (Selu iha Fatin / Bayar di Tempat)", qrCode: "" },
                            { name: "🏦 BNCTL Bank Transfer", qrCode: "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=BNCTL-SERPRIMA-123456789" },
                            { name: "📱 MOSAN / Telemor E-Wallet", qrCode: "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=MOSAN-SERPRIMA-74026697" }
                        ];
                    }
                    if (!shopSettings.expeditions) {
                        shopSettings.expeditions = [
                            "🛵 Kurir Toko (Area Dili)",
                            "🚌 Angkuna / Bus Inter-Distritu",
                            "🏪 Foti Rasik iha Loja (Self Pick Up)"
                        ];
                    }
                    if (!shopSettings.categories) {
                        shopSettings.categories = ["Moda", "Elektrónika", "Produtu Dijital", "Uma Laran", "Asesóriu"];
                    }
                    if (shopSettings.bannerData) {
                        bannerData = { ...bannerData, ...shopSettings.bannerData };
                        adminBannerImages = [...bannerData.images];
                    }
                    adminPaymentMethods = [...shopSettings.paymentMethods];
                    adminExpeditions = [...shopSettings.expeditions];
                    adminCategories = [...shopSettings.categories];
                    applyBrandSettings();
                }
            } catch(e) { console.warn("Local settings load:", e); }

            if (!isCanvasPreview && supabaseClient) {
                try {
                    const { data, error } = await supabaseClient.from('shop_settings').select('*').eq('id', 1).single();
                    if (data && data.settings_data) {
                        shopSettings = { ...shopSettings, ...data.settings_data };
                        if (!shopSettings.paymentMethods) {
                            shopSettings.paymentMethods = [
                                { name: "💵 COD (Selu iha Fatin / Bayar di Tempat)", qrCode: "" },
                                { name: "🏦 BNCTL Bank Transfer", qrCode: "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=BNCTL-SERPRIMA-123456789" },
                                { name: "📱 MOSAN / Telemor E-Wallet", qrCode: "https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=MOSAN-SERPRIMA-74026697" }
                            ];
                        }
                        if (!shopSettings.expeditions) {
                            shopSettings.expeditions = [
                                "🛵 Kurir Toko (Area Dili)",
                                "🚌 Angkuna / Bus Inter-Distritu",
                                "🏪 Foti Rasik iha Loja (Self Pick Up)"
                            ];
                        }
                        if (!shopSettings.categories) {
                            shopSettings.categories = ["Moda", "Elektrónika", "Produtu Dijital", "Uma Laran", "Asesóriu"];
                        }
                        if (shopSettings.bannerData) {
                            bannerData = { ...bannerData, ...shopSettings.bannerData };
                            adminBannerImages = [...bannerData.images];
                        }
                        adminPaymentMethods = [...shopSettings.paymentMethods];
                        adminExpeditions = [...shopSettings.expeditions];
                        adminCategories = [...shopSettings.categories];
                        localStorage.setItem('serprima_shop_settings', JSON.stringify(shopSettings));
                        applyBrandSettings();
                    }
                } catch(e) { console.warn("Shop settings DB fetch:", e); }
            }

            // Terapkan pengaturan Kurs dari Database
            if (shopSettings.currency) currentCurrency = shopSettings.currency;
            if (shopSettings.exchangeRate) exchangeRate = shopSettings.exchangeRate;
            
            const currSelect = document.getElementById('admin-currency-select');
            const rateInput = document.getElementById('admin-exchange-rate');
            if(currSelect) currSelect.value = currentCurrency;
            if(rateInput) rateInput.value = exchangeRate;
        }

        async function loadProducts() {
            const grid = document.getElementById('product-grid');
            const loadingMsg = translations[currentLang]?.loading_products || 'Buka dadus produtu...';

            grid.innerHTML = `
                <div class="col-span-full py-12 text-center text-gray-400 space-y-2">
                    <i class="fa-solid fa-spinner fa-spin text-3xl text-serprima"></i>
                    <p class="text-sm">${loadingMsg}</p>
                </div>
            `;

            if (isCanvasPreview || !supabaseClient) {
                globalProducts = DUMMY_PRODUCTS;
                await preloadCategoryTranslations(currentLang);
                await preloadBadgeTranslations(currentLang);
                renderProducts();
                checkUrlForProduct();
            } else {
                try {
                    const { data, error } = await supabaseClient.from('products').select('*').order('created_at', { ascending: false });
                    if (error) throw error;
                    if (data && data.length > 0) {
                        globalProducts = data.map(item => {
                            let parsedImages = [];
                            if (Array.isArray(item.images)) {
                                parsedImages = item.images.filter(img => img && typeof img === 'string' && img.trim() !== '');
                            } else if (typeof item.images === 'string') {
                                try { 
                                    const json = JSON.parse(item.images); 
                                    if (Array.isArray(json)) {
                                        parsedImages = json.filter(img => img && typeof img === 'string' && img.trim() !== '');
                                    } else if (typeof json === 'string' && json.trim() !== '') {
                                        parsedImages = [item.images.trim()];
                                    }
                                } catch(e) { 
                                    if (item.images.trim() !== '') parsedImages = [item.images.trim()]; 
                                }
                            }

                            // Ekstrak Custom Badge & Stok dari Deskripsi
                            let rawDesc = item.description || item.desc || '';
                            let extractedBadge = '';
                            let extractedStock = null;

                            const badgeMatch = rawDesc.match(/\[BADGE:(.*?)\]/);
                            if (badgeMatch) {
                                extractedBadge = badgeMatch[1];
                                rawDesc = rawDesc.replace(/\[BADGE:.*?\]\n?/, '').trim();
                            }

                            const stockMatch = rawDesc.match(/\[STOCK:(.*?)\]/);
                            if (stockMatch) {
                                extractedStock = parseInt(stockMatch[1], 10);
                                rawDesc = rawDesc.replace(/\[STOCK:.*?\]\n?/, '').trim();
                            }

                            let parsedVariantsData = [];
                            if (Array.isArray(item.variants_data)) {
                                parsedVariantsData = item.variants_data;
                            } else if (Array.isArray(item.variantsData)) {
                                parsedVariantsData = item.variantsData;
                            } else if (typeof item.variants_data === 'string') {
                                try { parsedVariantsData = JSON.parse(item.variants_data); } catch(e) { parsedVariantsData = []; }
                            } else if (typeof item.variantsData === 'string') {
                                try { parsedVariantsData = JSON.parse(item.variantsData); } catch(e) { parsedVariantsData = []; }
                            }

                            return {
                                id: item.id,
                                title: item.title || item.name || 'Produk',
                                price: parseFloat(item.price) || 0,
                                original_price: parseFloat(item.original_price) || 0,
                                category: item.category || 'Elektrónika',
                                image: (parsedImages && parsedImages.length > 0) ? parsedImages[0] : (item.image || "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80"),
                                images: parsedImages,
                                description: rawDesc,
                                custom_badge: extractedBadge,
                                stock: extractedStock,
                                variantsData: parsedVariantsData,
                                variants: item.variants || (parsedVariantsData.map(v => v.name).join(', ')),
                                rating: parseFloat(item.rating) || 5.0,
                                sold: parseInt(item.sold) || 0,
                                created_at: item.created_at
                            };
                        });
                    } else {
                        globalProducts = DUMMY_PRODUCTS;
                    }
                    await preloadCategoryTranslations(currentLang);
                    await preloadBadgeTranslations(currentLang);
                    renderProducts();
                    checkUrlForProduct();
                } catch (err) {
                    console.error("Error fetching Supabase products:", err);
                    globalProducts = DUMMY_PRODUCTS;
                    await preloadCategoryTranslations(currentLang);
                    await preloadBadgeTranslations(currentLang);
                    renderProducts();
                    checkUrlForProduct();
                }
            }
        }

        function checkUrlForProduct() {
            try {
                const urlParams = new URLSearchParams(window.location.search);
                let prodId = urlParams.get('product');
                let trackCode = urlParams.get('track');

                if (!prodId && window.location.hash.startsWith('#product-')) {
                    prodId = window.location.hash.replace('#product-', '');
                }

                if (prodId) {
                    const targetProduct = globalProducts.find(p => String(p.id) === String(prodId));
                    if (targetProduct) {
                        openProductDetailModal(targetProduct.id);
                    }
                }

                if (trackCode) {
                    openTrackingModal();
                    document.getElementById('tracking-code-input').value = trackCode;
                    searchOrderTracking();
                }
            } catch (err) {
                console.warn("Deep link check notice:", err);
            }
        }

        function renderProducts() {
            const grid = document.getElementById('product-grid');
            grid.innerHTML = '';

            const filtered = currentCategory === 'all' 
                ? globalProducts 
                : globalProducts.filter(p => {
                    if (!p.category) return false;
                    const pCat = p.category.trim();
                    const currCat = currentCategory.trim();
                    
                    // 1. Pencocokan Persis (Exact Match)
                    if (pCat === currCat) return true;
                    
                    // 2. Pencocokan mengabaikan huruf besar/kecil (Case-Insensitive)
                    if (pCat.toLowerCase() === currCat.toLowerCase()) return true;
                    
                    // 3. Pencocokan Cerdas via Kamus Terjemahan (Translated Match)
                    // Menghubungkan produk lama dengan kategori baru yang sudah ditranslasi
                    const locP = getLocalizedCategoryName(pCat);
                    const locC = getLocalizedCategoryName(currCat);
                    if (locP && locC && locP.toLowerCase() === locC.toLowerCase()) return true;
                    
                    return false;
                });

            if (filtered.length === 0) {
                const emptyMsg = translations[currentLang]?.empty_category || "La iha produtu iha kategoria ne'e.";
                grid.innerHTML = `
                    <div class="col-span-full py-12 text-center text-gray-400">
                        <i class="fa-solid fa-box-open text-4xl mb-2"></i>
                        <p class="text-sm">${emptyMsg}</p>
                    </div>
                `;
                return;
            }

            const defaultBadgeText = translations[currentLang]?.new_arrival || 'Sasan Foun';
            const addCartBtnTooltip = translations[currentLang]?.add_cart || '+ Kariñu';
            const outOfStockTooltip = translations[currentLang]?.stock_empty || 'Stok Kosong';
            const stockLeftText = translations[currentLang]?.stock_left || 'Sisa Stok: ';
            const soldText = translations[currentLang]?.sold_label || 'Terjual';

            filtered.forEach(p => {
                const displayImg = (p.images && p.images.length > 0 && p.images[0]) 
                    ? p.images[0] 
                    : (p.image || "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80");
                
                const localizedCatName = getLocalizedCategoryName(p.category) || 'PRODUTU';
                const finalBadgeText = p.custom_badge ? (getLocalizedBadgeName(p.custom_badge) || p.custom_badge) : defaultBadgeText;
                
                const isOutOfStock = p.stock === 0;
                
                const discountPercent = calculateDiscountPercentage(p.price, p.original_price);
                const discountBadge = discountPercent > 0
                    ? `<span class="bg-red-100 text-red-600 text-[10px] font-bold px-1.5 py-0.5 rounded shadow-sm">-${discountPercent}%</span>`
                    : '';
                const priceDisplay = p.original_price > p.price
                    ? `<div class="flex flex-col"><div class="flex items-center gap-1"><span class="font-black text-serprima text-base">${formatPrice(p.price)}</span>${discountBadge}</div><span class="text-[10px] text-gray-400 line-through">${formatPrice(p.original_price)}</span></div>`
                    : `<span class="font-black text-serprima text-base">${formatPrice(p.price)}</span>`;

                const imgOverlay = isOutOfStock ? `<div class="absolute inset-0 bg-white/60 flex items-center justify-center z-10 backdrop-blur-[1px]"><span class="bg-red-600 text-white font-black text-xs px-3 py-1.5 rounded-md shadow-lg transform -rotate-12 border border-white uppercase tracking-wider">${outOfStockTooltip}</span></div>` : '';
                
                const cartButtonHtml = isOutOfStock 
                    ? `<button onclick="handleOutOfStock()" class="bg-gray-200 text-gray-400 p-2.5 rounded-xl cursor-not-allowed flex items-center justify-center shadow-sm" title="${outOfStockTooltip}"><i class="fa-solid fa-ban text-sm"></i></button>`
                    : `<button onclick="handleAddToCartClick('${p.id}')" class="bg-gray-100 hover:bg-serprima hover:text-white text-gray-700 p-2.5 rounded-xl transition cursor-pointer flex items-center justify-center shadow-sm" title="${addCartBtnTooltip}"><i class="fa-solid fa-cart-plus text-sm"></i></button>`;

                let stockHtml = '';
                if (p.stock !== null && p.stock !== undefined) {
                    if (p.stock > 0) {
                        stockHtml = `<div class="text-orange-600 font-bold text-[10px] mt-1.5 bg-orange-50 inline-flex items-center gap-1 px-1.5 py-0.5 rounded border border-orange-100 w-max"><i class="fa-solid fa-box-open"></i> ${stockLeftText}${p.stock}</div>`;
                    } else {
                        stockHtml = `<div class="text-red-600 font-bold text-[10px] mt-1.5 bg-red-50 inline-flex items-center gap-1 px-1.5 py-0.5 rounded border border-red-100 w-max"><i class="fa-solid fa-ban"></i> ${outOfStockTooltip}</div>`;
                    }
                }

                const card = document.createElement('div');
                card.className = "bg-white rounded-2xl overflow-hidden border shadow-sm hover:shadow-md transition flex flex-col justify-between group relative";
                
                card.innerHTML = `
                    <div class="flex-1 flex flex-col">
                        <div onclick="openProductDetailModal('${p.id}')" class="w-full h-56 sm:h-64 bg-slate-100 relative overflow-hidden cursor-pointer flex items-center justify-center p-2 rounded-t-2xl">
                            ${imgOverlay}
                            <img src="${displayImg}" alt="${p.title}" 
                                onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';"
                                class="max-w-full max-h-full object-contain group-hover:scale-105 transition duration-300 rounded-lg drop-shadow-sm">
                            <span class="absolute top-2 left-2 bg-serprima text-white font-bold text-[10px] uppercase px-2 py-0.5 rounded shadow">
                                ${localizedCatName}
                            </span>
                            <span class="absolute bottom-2 left-2 bg-yellow-400 text-red-950 font-bold text-[9px] px-1.5 py-0.5 rounded shadow">
                                ${finalBadgeText}
                            </span>
                        </div>

                        <div class="p-3 space-y-1.5 flex-1 flex flex-col justify-between">
                            <h3 onclick="openProductDetailModal('${p.id}')" class="font-bold text-gray-800 text-sm line-clamp-2 cursor-pointer hover:text-serprima transition">
                                ${p.title}
                            </h3>
                            <div>
                                <div class="flex items-center gap-1 text-[11px] text-gray-500">
                                    <i class="fa-solid fa-star text-yellow-400"></i>
                                    <span>${p.rating || '5.0'}</span>
                                    <span>•</span>
                                    <span>${p.sold || '0'} ${soldText}</span>
                                </div>
                                ${stockHtml}
                            </div>
                        </div>
                    </div>

                    <div class="p-3 pt-0 flex items-center justify-between mt-1 gap-2">
                        <div class="flex-1 min-w-0">
                            ${priceDisplay}
                        </div>
                        <div class="flex items-center gap-1.5 flex-shrink-0">
                            <button onclick="copyProductLink('${p.id}', event)" class="bg-gray-100 hover:bg-blue-600 hover:text-white text-gray-600 p-2.5 rounded-xl transition cursor-pointer flex items-center justify-center shadow-sm" title="Salin Tautan Produk">
                                <i class="fa-solid fa-link text-sm"></i>
                            </button>
                            ${cartButtonHtml}
                        </div>
                    </div>
                `;
                grid.appendChild(card);
            });
        }

        function copyProductLink(productId, event) {
            if (event) event.stopPropagation(); // Mencegah modal terbuka jika klik dari kartu
            const product = globalProducts.find(p => String(p.id) === String(productId));
            const baseUrl = window.location.href.split('?')[0].split('#')[0];
            const productUrl = `${baseUrl}?product=${productId}`;
            const t = translations[currentLang] || translations['tl'];

            let copyText = productUrl;
            if (product) {
                // Trik Cerdas SPA: Menyalin format Teks Kaya (Rich Text) agar saat di-paste di WhatsApp, detail dan harga langsung muncul!
                copyText = `🛒 *${product.title}*\n💰 *${t.copy_price || 'Presu'}:* ${formatPrice(product.price)}\n\n👉 *${t.copy_detail || 'Hare Detallu'}:*\n${productUrl}`;
            }

            const textArea = document.createElement("textarea");
            textArea.value = copyText;
            // Posisikan sembunyi agar tidak mengganggu layout UI
            textArea.style.position = "absolute";
            textArea.style.opacity = "0";
            document.body.appendChild(textArea);
            textArea.select();
            
            try {
                document.execCommand('copy');
                if (typeof Swal !== 'undefined') {
                    Swal.fire({
                        icon: 'success',
                        title: t.swal_copy_success || 'Link Terkopi!',
                        text: t.swal_copy_success_msg || 'Tautan & info produk berhasil disalin, siap dipaste (tempel) di WhatsApp/FB.',
                        toast: true,
                        position: 'bottom-end',
                        showConfirmButton: false,
                        timer: 3000
                    });
                }
            } catch (err) {
                console.error('Gagal menyalin link', err);
            }
            document.body.removeChild(textArea);
        }

        function renderGalleryThumbnails(images) {
            const container = document.getElementById('modal-thumbnails-container');
            if (!container) return;
            container.innerHTML = '';
            
            modalImagesList = images || [];
            modalImageCurrentIdx = 0;

            if (!images || !Array.isArray(images) || images.length <= 1) {
                container.classList.add('hidden');
                return;
            }
            
            container.classList.remove('hidden');
            images.forEach((imgUrl, index) => {
                if (!imgUrl) return;
                const thumb = document.createElement('img');
                thumb.src = imgUrl;
                thumb.onerror = function() {
                    this.onerror = null;
                    this.src = 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';
                };
                thumb.className = `w-12 h-12 object-contain bg-slate-100 rounded-lg border-2 cursor-pointer transition flex-shrink-0 p-0.5 ${index === 0 ? 'border-serprima scale-105' : 'border-gray-200 opacity-70 hover:opacity-100'}`;
                thumb.onclick = function() {
                    modalImageCurrentIdx = index;
                    applyModalImageByIndex(index);
                };
                container.appendChild(thumb);
            });
        }

        // --- Fungsi Touch / Swipe Modal Image ---
        function handleTouchStart(e) {
            touchStartX = e.type.includes('mouse') ? e.screenX : e.changedTouches[0].screenX;
        }

        function handleTouchEnd(e) {
            touchEndX = e.type.includes('mouse') ? e.screenX : e.changedTouches[0].screenX;
            handleSwipeGesture();
        }

        function handleSwipeGesture() {
            if (modalImagesList.length <= 1) return; 

            const diffX = touchStartX - touchEndX;
            const threshold = 40; // Sensitivitas jarak geser

            if (diffX > threshold) {
                // Geser Kiri -> Next Image
                modalImageCurrentIdx = (modalImageCurrentIdx + 1) % modalImagesList.length;
                applyModalImageByIndex(modalImageCurrentIdx);
            } else if (diffX < -threshold) {
                // Geser Kanan -> Prev Image
                modalImageCurrentIdx = (modalImageCurrentIdx - 1 + modalImagesList.length) % modalImagesList.length;
                applyModalImageByIndex(modalImageCurrentIdx);
            }
        }

        function applyModalImageByIndex(idx) {
            if (!modalImagesList || modalImagesList.length === 0) return;
            const imgUrl = modalImagesList[idx];
            const mainImgEl = document.getElementById('modal-product-img');
            
            // Efek transisi pudar (fade) singkat saat berganti foto
            mainImgEl.style.opacity = '0.4';
            setTimeout(() => {
                mainImgEl.src = imgUrl;
                mainImgEl.style.opacity = '1';
            }, 150);

            const container = document.getElementById('modal-thumbnails-container');
            if (container) {
                Array.from(container.children).forEach((child, i) => {
                    if (i === idx) {
                        child.classList.remove('border-gray-200', 'opacity-70');
                        child.classList.add('border-serprima', 'scale-105');
                        // Otomatis scroll thumbnail di bawah agar gambar yang aktif selalu terlihat di layar
                        child.scrollIntoView({ behavior: 'smooth', block: 'nearest', inline: 'center' });
                    } else {
                        child.classList.remove('border-serprima', 'scale-105');
                        child.classList.add('border-gray-200', 'opacity-70');
                    }
                });
            }
        }

        function closeProductDetailModal() {
            const modal = document.getElementById('product-detail-modal');
            if (modal) {
                modal.classList.add('hidden');
            }
            try {
                const cleanUrl = window.location.pathname;
                window.history.replaceState(null, '', cleanUrl);
                
                // Kembalikan judul tab browser & meta tags ke default sesuai bahasa
                const t = translations[currentLang] || translations['tl'];
                const metaTitle = t.meta_title || (shopSettings.brandName + " - Belanja Mudah & Cepat");
                const metaDesc = t.meta_desc || "Temukan berbagai produk impianmu dengan penawaran terbaik dan harga termurah.";
                
                document.title = metaTitle;
                
                const ogTitle = document.querySelector('meta[property="og:title"]');
                if (ogTitle) ogTitle.setAttribute("content", metaTitle);
                
                const ogDesc = document.querySelector('meta[property="og:description"]');
                const normDesc = document.querySelector('meta[name="description"]');
                if (ogDesc) ogDesc.setAttribute("content", metaDesc);
                if (normDesc) normDesc.setAttribute("content", metaDesc);
            } catch (e) {
                console.warn("History state update notice:", e);
            }
        }

        async function openProductDetailModal(productId) {
            const product = globalProducts.find(p => String(p.id) === String(productId));
            if (!product) return;

            activeModalProduct = product;
            autoDetectClientLocation(); 

            try {
                const cleanUrl = window.location.pathname + `?product=${product.id}`;
                window.history.replaceState(null, '', cleanUrl);
                
                // [SEO & CRAWLER OPTIMIZATION]
                // Mengupdate Meta Tags & Document Title secara dinamis untuk Browser & Bot Scraper yang mendukung JS (seperti Googlebot)
                document.title = `${product.title} - ${shopSettings.brandName || 'Serprima'}`;
                
                const metaOgTitle = document.querySelector('meta[property="og:title"]');
                if (metaOgTitle) metaOgTitle.setAttribute("content", product.title);
                
                const metaOgDesc = document.querySelector('meta[property="og:description"]');
                const metaDesc = document.querySelector('meta[name="description"]');
                const cleanDesc = (product.description || "").substring(0, 150) + "...";
                if (metaOgDesc) metaOgDesc.setAttribute("content", cleanDesc);
                if (metaDesc) metaDesc.setAttribute("content", cleanDesc);

                const metaOgImg = document.querySelector('meta[property="og:image"]');
                const pImg = (product.images && product.images.length > 0) ? product.images[0] : product.image;
                if (metaOgImg) {
                    metaOgImg.setAttribute("content", pImg);
                } else {
                    const newMetaImg = document.createElement('meta');
                    newMetaImg.setAttribute("property", "og:image");
                    newMetaImg.setAttribute("content", pImg);
                    document.head.appendChild(newMetaImg);
                }
            } catch (e) {
                console.warn("History state & Meta update notice:", e);
            }

            const mainImg = (product.images && product.images.length > 0 && product.images[0]) ? product.images[0] : product.image;

            document.getElementById('modal-product-category').innerText = getLocalizedCategoryName(product.category) || 'Detail Produtu';
            document.getElementById('modal-product-img').src = mainImg;
            
            const defaultBadgeText = translations[currentLang]?.new_arrival || 'Sasan Foun';
            document.getElementById('modal-product-badge').innerText = product.custom_badge ? (getLocalizedBadgeName(product.custom_badge) || product.custom_badge) : defaultBadgeText;
            
            document.getElementById('modal-product-title').innerText = product.title;
            
            document.getElementById('modal-product-price').innerText = formatPrice(product.price);
            
            const origPriceEl = document.getElementById('modal-product-original-price');
            const discountBadgeEl = document.getElementById('modal-product-discount-badge');
            
            const discountPercent = calculateDiscountPercentage(product.price, product.original_price);
            if (discountPercent > 0) {
                origPriceEl.innerText = formatPrice(product.original_price);
                origPriceEl.classList.remove('hidden');
                discountBadgeEl.innerText = `-${discountPercent}%`;
                discountBadgeEl.classList.remove('hidden');
            } else {
                origPriceEl.classList.add('hidden');
                discountBadgeEl.classList.add('hidden');
            }

            document.getElementById('modal-product-rating').innerText = product.rating || '5.0';
            const soldText = translations[currentLang]?.sold_label || 'Terjual';
            document.getElementById('modal-product-sold').innerText = `${product.sold || '0'} ${soldText}`;

            const stockDisplay = document.getElementById('modal-stock-display');
            if (product.stock !== null && product.stock !== undefined) {
                stockDisplay.classList.remove('hidden');
                stockDisplay.classList.add('flex');
                if (product.stock > 0) {
                    stockDisplay.className = "flex justify-end mt-1 text-[11px] font-extrabold text-orange-600 bg-orange-50 px-2 py-0.5 rounded border border-orange-100 items-center gap-1 w-max ml-auto";
                    stockDisplay.innerHTML = `<i class="fa-solid fa-box-open"></i> ${translations[currentLang]?.stock_left || 'Sisa Stok: '} ${product.stock}`;
                } else {
                    stockDisplay.className = "flex justify-end mt-1 text-[11px] font-extrabold text-red-600 bg-red-50 px-2 py-0.5 rounded border border-red-100 items-center gap-1 w-max ml-auto";
                    stockDisplay.innerHTML = `<i class="fa-solid fa-ban"></i> ${translations[currentLang]?.stock_empty || 'Stok Kosong'}`;
                }
            } else {
                stockDisplay.classList.add('hidden');
                stockDisplay.classList.remove('flex');
            }

            const prodImgs = (product.images && product.images.length > 0) ? product.images : [mainImg];
            renderGalleryThumbnails(prodImgs);

            const variantContainer = document.getElementById('modal-variant-container');
            const variantSelect = document.getElementById('modal-variant-select');
            variantSelect.innerHTML = '';

            let hasVariants = false;

            if (product.variantsData && Array.isArray(product.variantsData) && product.variantsData.length > 0) {
                hasVariants = true;
                const defaultOpt = document.createElement('option');
                defaultOpt.value = "";
                defaultOpt.disabled = false;
                defaultOpt.selected = true;
                defaultOpt.innerText = "-- " + (translations[currentLang]?.select_variant || "Lihat Foto Utama / Pilih Varian") + " --";
                variantSelect.appendChild(defaultOpt);

                product.variantsData.forEach(v => {
                    const opt = document.createElement('option');
                    opt.value = v.name;
                    const varPrice = v.price && parseFloat(v.price) > 0 ? parseFloat(v.price) : product.price;
                    // PERBAIKAN: Tampilkan harga pada setiap opsi varian secara eksplisit
                    opt.innerText = `${v.name} - ${formatPrice(varPrice)}`;
                    
                    let vImgs = (v.images && Array.isArray(v.images) && v.images.length > 0)
                        ? v.images.filter(img => img && typeof img === 'string' && img.trim() !== '')
                        : (v.image && typeof v.image === 'string' && v.image.trim() !== '' ? [v.image.trim()] : []);

                    if (vImgs.length > 0) {
                        opt.setAttribute('data-img', vImgs[0]);
                        opt.setAttribute('data-imgs', JSON.stringify(vImgs));
                    }
                    opt.setAttribute('data-price', varPrice);
                    
                    const vOrig = parseFloat(v.original_price || v.origPrice || 0);
                    if (vOrig > 0) {
                        opt.setAttribute('data-orig-price', vOrig);
                    } else if (product.original_price > 0) {
                        opt.setAttribute('data-orig-price', product.original_price);
                    }
                    variantSelect.appendChild(opt);
                });
            } else if (product.variants && typeof product.variants === 'string' && product.variants.trim() !== '') {
                hasVariants = true;
                const defaultOpt = document.createElement('option');
                defaultOpt.value = "";
                defaultOpt.disabled = false;
                defaultOpt.selected = true;
                defaultOpt.innerText = "-- " + (translations[currentLang]?.select_variant || "Lihat Foto Utama / Pilih Varian") + " --";
                variantSelect.appendChild(defaultOpt);

                const vList = product.variants.split(',');
                vList.forEach(v => {
                    const opt = document.createElement('option');
                    opt.value = v.trim();
                    // PERBAIKAN: Tampilkan harga pada varian berbasis daftar teks
                    opt.innerText = `${v.trim()} - ${formatPrice(product.price)}`;
                    opt.setAttribute('data-price', product.price);
                    if (product.original_price > product.price) {
                        opt.setAttribute('data-orig-price', product.original_price);
                    }
                    if (product.images && product.images.length > 0) {
                        opt.setAttribute('data-img', product.images[0]);
                        opt.setAttribute('data-imgs', JSON.stringify(product.images));
                    }
                    variantSelect.appendChild(opt);
                });
            }

            if (hasVariants) {
                variantContainer.classList.remove('hidden');
            } else {
                variantContainer.classList.add('hidden');
                const opt = document.createElement('option');
                opt.value = "Default";
                opt.innerText = "Standard";
                opt.setAttribute('data-price', product.price);
                if (product.images && product.images.length > 0) {
                    opt.setAttribute('data-img', product.images[0]);
                    opt.setAttribute('data-imgs', JSON.stringify(product.images));
                }
                variantSelect.appendChild(opt);
            }

            onModalVariantChange();

            const shareBtn = document.getElementById('modal-share-btn');
            if (shareBtn) {
                shareBtn.onclick = function(e) {
                    copyProductLink(product.id, e);
                };
            }

            const modalAddCartBtn = document.getElementById('modal-add-cart-btn');
            if (product.stock === 0) {
                modalAddCartBtn.className = "flex-1 bg-gray-400 text-gray-200 font-bold py-2.5 rounded-xl shadow text-sm flex items-center justify-center gap-2 cursor-not-allowed";
                modalAddCartBtn.innerHTML = `<i class="fa-solid fa-ban"></i> <span data-i18n="stock_empty">${translations[currentLang]?.stock_empty || 'Stok Kosong'}</span>`;
                modalAddCartBtn.onclick = handleOutOfStock;
            } else {
                modalAddCartBtn.className = "flex-1 bg-serprima text-white font-bold py-2.5 rounded-xl shadow transition text-sm flex items-center justify-center gap-2 cursor-pointer hover:opacity-90";
                modalAddCartBtn.innerHTML = `<i class="fa-solid fa-cart-plus"></i> <span data-i18n="add_cart">${translations[currentLang]?.add_cart || '+ Kariñu'}</span>`;
                modalAddCartBtn.onclick = function() {
                    const selectedVariantName = variantSelect.value;
                    if (hasVariants && (!selectedVariantName || selectedVariantName === "")) {
                        const t = translations[currentLang] || translations['tl'];
                        Swal.fire({
                            icon: 'warning',
                            title: t.swal_data_incomplete || 'Pilih Varian',
                            text: 'Favór hili variaasaun uluk! (Silakan pilih varian terlebih dahulu)',
                            confirmButtonColor: shopSettings.themeColor || '#e53e3e'
                        });
                        return;
                    }
                    const selectedOpt = variantSelect.options[variantSelect.selectedIndex];
                    const selectedVariantImg = (selectedOpt && selectedOpt.getAttribute('data-img')) ? selectedOpt.getAttribute('data-img') : mainImg;
                    const selectedVariantPrice = (selectedOpt && selectedOpt.getAttribute('data-price')) ? parseFloat(selectedOpt.getAttribute('data-price')) : product.price;
                    
                    addToCart(product.id, selectedVariantName || 'Default', selectedVariantImg, selectedVariantPrice);
                    closeProductDetailModal();
                };
            }

            document.getElementById('modal-desc-skeleton').classList.remove('hidden');
            document.getElementById('modal-desc-text').classList.add('hidden');

            changeLanguage(currentLang);

            document.getElementById('product-detail-modal').classList.remove('hidden');

            const translatedDesc = await translateUnlimitedText(product.description || "Deskripsi tidak tersedia.", currentLang);

            document.getElementById('modal-desc-skeleton').classList.add('hidden');
            const descEl = document.getElementById('modal-desc-text');
            descEl.innerText = translatedDesc;
            descEl.classList.remove('hidden');
        }

        function onModalVariantChange() {
            if (!activeModalProduct) return;
            const variantSelect = document.getElementById('modal-variant-select');
            if (!variantSelect || variantSelect.options.length === 0) return;

            const selectedOpt = variantSelect.options[variantSelect.selectedIndex];
            
            // Jika opsi petunjuk ("") yang terpilih, tetap tampilkan Foto Utama
            if (!selectedOpt || selectedOpt.value === "") {
                const prodImgs = (activeModalProduct.images && activeModalProduct.images.length > 0) 
                    ? activeModalProduct.images 
                    : [activeModalProduct.image || "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80"];
                
                document.getElementById('modal-product-img').src = prodImgs[0] || '';
                renderGalleryThumbnails(prodImgs);

                document.getElementById('modal-product-price').innerText = formatPrice(activeModalProduct.price);
                
                const origPriceEl = document.getElementById('modal-product-original-price');
                const discountBadgeEl = document.getElementById('modal-product-discount-badge');
                
                const discountPercent = calculateDiscountPercentage(activeModalProduct.price, activeModalProduct.original_price);
                if (discountPercent > 0) {
                    origPriceEl.innerText = formatPrice(activeModalProduct.original_price);
                    origPriceEl.classList.remove('hidden');
                    discountBadgeEl.innerText = `-${discountPercent}%`;
                    discountBadgeEl.classList.remove('hidden');
                } else {
                    origPriceEl.classList.add('hidden');
                    discountBadgeEl.classList.add('hidden');
                }
                return;
            }

            let variantImgs = [];
            if (selectedOpt && selectedOpt.getAttribute('data-imgs')) {
                try {
                    variantImgs = JSON.parse(selectedOpt.getAttribute('data-imgs'));
                } catch(e) { variantImgs = []; }
            }
            if (variantImgs.length === 0 && selectedOpt && selectedOpt.getAttribute('data-img')) {
                variantImgs = [selectedOpt.getAttribute('data-img')];
            }

            const prodImgs = (activeModalProduct.images && activeModalProduct.images.length > 0) 
                ? activeModalProduct.images 
                : [activeModalProduct.image || "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80"];

            let isCustomVariantImg = false;
            if (variantImgs.length > 0 && variantImgs[0] !== prodImgs[0]) {
                isCustomVariantImg = true;
            }

            if (isCustomVariantImg) {
                document.getElementById('modal-product-img').src = variantImgs[0];
                renderGalleryThumbnails(variantImgs);
            } else {
                document.getElementById('modal-product-img').src = prodImgs[0] || '';
                renderGalleryThumbnails(prodImgs);
            }

            const varPrice = (selectedOpt && selectedOpt.getAttribute('data-price')) ? parseFloat(selectedOpt.getAttribute('data-price')) : activeModalProduct.price;
            document.getElementById('modal-product-price').innerText = formatPrice(varPrice);

            const origPriceEl = document.getElementById('modal-product-original-price');
            const discountBadgeEl = document.getElementById('modal-product-discount-badge');

            let varOrig = 0;
            if (selectedOpt.getAttribute('data-orig-price')) {
                varOrig = parseFloat(selectedOpt.getAttribute('data-orig-price'));
            } else if (activeModalProduct.original_price > varPrice) {
                varOrig = activeModalProduct.original_price;
            }

            const discountPercent = calculateDiscountPercentage(varPrice, varOrig);
            if (discountPercent > 0) {
                origPriceEl.innerText = formatPrice(varOrig);
                origPriceEl.classList.remove('hidden');
                discountBadgeEl.innerText = `-${discountPercent}%`;
                discountBadgeEl.classList.remove('hidden');
            } else {
                origPriceEl.classList.add('hidden');
                discountBadgeEl.classList.add('hidden');
            }
        }

        function submitWaInquiry() {
            if (!activeModalProduct) return;
            const product = activeModalProduct;
            const variantSelect = document.getElementById('modal-variant-select');
            const selectedVariant = variantSelect ? variantSelect.value : "Default";
            const selectedOpt = variantSelect ? variantSelect.options[variantSelect.selectedIndex] : null;
            const currentPrice = (selectedOpt && selectedOpt.getAttribute('data-price')) ? parseFloat(selectedOpt.getAttribute('data-price')) : product.price;
            
            const baseUrl = window.location.href.split('?')[0].split('#')[0];
            const productPageUrl = `${baseUrl}?product=${product.id}`;
            const gpsUrl = document.getElementById('buyer-gps-url') ? document.getElementById('buyer-gps-url').value : '';

            const t = translations[currentLang] || translations['tl'];

            let waMsg = `${(t.wa_inq_greeting || "Halo {brand}, ha'u hakarak husu kona-ba produtu ne'e:").replace('{brand}', shopSettings.brandName)}\n\n`;
            waMsg += `📌 *${product.title}*\n`;
            waMsg += `🏷 *${t.wa_inq_cat || 'Kategoria'}:* ${getLocalizedCategoryName(product.category) || '-'}\n`;
            waMsg += `💰 *${t.wa_inq_price || 'Presu'}:* ${formatPrice(currentPrice)}\n`;
            if (selectedVariant && selectedVariant !== "Default") {
                waMsg += `🔹 *${t.wa_inq_var || 'Varian/Spesifikasi'}:* ${selectedVariant}\n`;
            }
            if (gpsUrl) {
                if (clientLocationAddressName) {
                    waMsg += `📍 *${t.wa_inq_loc || 'Naran Lokasi / Alamat (Maps)'}:* ${clientLocationAddressName}\n`;
                }
                waMsg += `🗺 *${t.wa_inq_route || 'Rute Maps'}:* ${gpsUrl}\n`;
            }
            waMsg += `🔗 *${t.wa_inq_link || 'Link Produtu'}:* ${productPageUrl}\n\n`;
            waMsg += `${t.wa_inq_closing || "Favór fornese informasaun klara. Obrigadu!"}`;

            waMsg = waMsg.replace(/&#[0-9]+;?/g, '').replace(/\uFE0F/g, '');

            window.open(`https://api.whatsapp.com/send?phone=67074026697&text=${encodeURIComponent(waMsg)}`, '_blank');
        }

        function openCartModal() {
            renderCartItems();
            renderCheckoutDropdowns();
            document.getElementById('cart-modal').classList.remove('hidden');
        }

        function closeCartModal() {
            document.getElementById('cart-modal').classList.add('hidden');
        }

        function updateCartBadge() {
            const badge = document.getElementById('cart-badge');
            if (!badge) return;
            const totalQty = cart.reduce((sum, item) => sum + item.qty, 0);
            badge.innerText = totalQty;
            if (totalQty > 0) {
                badge.classList.remove('hidden');
            } else {
                badge.classList.add('hidden');
            }
        }

        function addToCart(productId, variantName, variantImg, variantPrice) {
            const product = globalProducts.find(p => String(p.id) === String(productId));
            if (!product) return;

            const itemVariant = variantName || 'Default';
            const itemPrice = (typeof variantPrice === 'number' && !isNaN(variantPrice)) ? variantPrice : product.price;
            const itemImg = variantImg || product.image;

            const existingIndex = cart.findIndex(item => String(item.id) === String(productId) && item.variant === itemVariant);

            if (existingIndex > -1) {
                cart[existingIndex].qty += 1;
            } else {
                cart.push({
                    id: product.id,
                    title: product.title,
                    variant: itemVariant,
                    image: itemImg,
                    price: itemPrice,
                    qty: 1
                });
            }

            updateCartBadge();
            renderCartItems();

            const t = translations[currentLang] || translations['tl'];
            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    icon: 'success',
                    title: t.swal_add_cart || 'Adisionadu ba Kariñu!',
                    text: (t.swal_add_cart_msg || `{title} ({var}) masuk ke keranjang.`).replace('{title}', product.title).replace('{var}', itemVariant),
                    toast: true,
                    position: 'bottom-end',
                    showConfirmButton: false,
                    timer: 2000
                });
            }
        }

        function handleAddToCartClick(productId) {
            const product = globalProducts.find(p => String(p.id) === String(productId));
            if (!product) return;

            const hasVariants = (product.variantsData && product.variantsData.length > 0) || 
                                (product.variants && product.variants.trim() !== '');

            if (hasVariants) {
                openProductDetailModal(productId);
            } else {
                addToCart(product.id, 'Default', product.image, product.price);
            }
        }

        function renderCartItems() {
            const container = document.getElementById('cart-items-list');
            const totalEl = document.getElementById('cart-total-price');
            if (!container) return;

            container.innerHTML = '';

            if (cart.length === 0) {
                container.innerHTML = `
                    <div class="py-12 text-center text-gray-400 space-y-2">
                        <i class="fa-solid fa-cart-flatbed text-4xl"></i>
                        <p class="text-sm font-medium">Kariñu Mamuk (Keranjang Kosong)</p>
                        <p class="text-xs text-gray-400">Hili produtu husi katálogu hodi Kompra.</p>
                    </div>
                `;
                if (totalEl) totalEl.innerText = formatPrice(0);
                return;
            }

            let grandTotal = 0;

            cart.forEach((item, index) => {
                const itemSubtotal = item.price * item.qty;
                grandTotal += itemSubtotal;

                const card = document.createElement('div');
                card.className = "bg-gray-50 border rounded-xl p-3 flex items-center justify-between gap-3 shadow-sm";
                card.innerHTML = `
                    <img src="${item.image}" onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';" class="w-14 h-14 object-contain rounded-lg bg-white border p-1 flex-shrink-0">
                    <div class="flex-1 min-w-0 space-y-1">
                        <h4 class="font-bold text-xs text-gray-800 truncate">${item.title}</h4>
                        ${item.variant !== 'Default' ? `<span class="inline-block bg-red-100 text-red-700 font-bold text-[10px] px-1.5 py-0.5 rounded">${item.variant}</span>` : ''}
                        <div class="text-xs font-black text-serprima">${formatPrice(item.price)}</div>
                    </div>
                    <div class="flex flex-col items-end gap-1.5">
                        <button onclick="removeFromCart(${index})" class="text-gray-400 hover:text-red-600 text-xs p-1 cursor-pointer" title="Hapus">
                            <i class="fa-solid fa-trash-can"></i>
                        </button>
                        <div class="flex items-center border rounded-lg bg-white overflow-hidden text-xs">
                            <button onclick="updateCartQty(${index}, -1)" class="px-2 py-0.5 bg-gray-100 hover:bg-gray-200 font-bold text-gray-700 cursor-pointer">-</button>
                            <span class="px-2 py-0.5 font-bold text-gray-800">${item.qty}</span>
                            <button onclick="updateCartQty(${index}, 1)" class="px-2 py-0.5 bg-gray-100 hover:bg-gray-200 font-bold text-gray-700 cursor-pointer">+</button>
                        </div>
                    </div>
                `;
                container.appendChild(card);
            });

            if (totalEl) totalEl.innerText = formatPrice(grandTotal);
        }

        function updateCartQty(index, change) {
            if (index < 0 || index >= cart.length) return;
            cart[index].qty += change;
            if (cart[index].qty <= 0) {
                cart.splice(index, 1);
            }
            updateCartBadge();
            renderCartItems();
        }

        function removeFromCart(index) {
            if (index < 0 || index >= cart.length) return;
            cart.splice(index, 1);
            updateCartBadge();
            renderCartItems();
        }

        function getBuyerGPS() {
            const t = translations[currentLang] || translations['tl'];
            const btnText = document.getElementById('gps-btn-text');
            if (btnText) btnText.innerText = t.gps_detecting || "Deteksi Lokasi GPS Akurat...";

            if (typeof Swal !== 'undefined') {
                Swal.fire({
                    title: t.gps_swal_title || 'Mencari Sinyal GPS Terkuat...',
                    html: t.gps_swal_html || 'Sistem sedang memindai satelit untuk mengunci lokasi <b>persis Anda saat ini</b>.<br><br><b class="text-red-600">PENTING:</b> Pastikan fitur GPS/Lokasi HP Anda MENYALA dan Anda berada di tempat terbuka (tidak terhalang atap tebal).',
                    allowOutsideClick: false,
                    didOpen: () => { Swal.showLoading(); }
                });
            }

            if ("geolocation" in navigator) {
                let watchId;
                let bestPosition = null;
                let timeoutId;

                const processBestPosition = async () => {
                    if (watchId) navigator.geolocation.clearWatch(watchId);
                    if (timeoutId) clearTimeout(timeoutId);

                    if (bestPosition) {
                        const lat = bestPosition.coords.latitude;
                        const lng = bestPosition.coords.longitude;
                        const accuracy = bestPosition.coords.accuracy;
                        
                        const gmapsUrl = `https://www.google.com/maps/dir/Dili,+Timor-Leste/${lat},${lng}`;

                        const gpsInput = document.getElementById('buyer-gps-url');
                        if (gpsInput) gpsInput.value = gmapsUrl;

                        const latInput = document.getElementById('buyer-lat');
                        if (latInput) latInput.value = lat;

                        const lngInput = document.getElementById('buyer-lng');
                        if (lngInput) lngInput.value = lng;

                        const addressName = await fetchAddressName(lat, lng);
                        const addressInput = document.getElementById('buyer-address');
                        if (addressInput && addressName) {
                            addressInput.value = addressName;
                        }

                        if (btnText) btnText.innerHTML = (t.gps_locked_btn || 'Lokasi Akurat Dikunci') + ' <i class="fa-solid fa-check text-green-600 ml-1"></i>';

                        if (typeof Swal !== 'undefined') {
                            const accStr = Math.round(accuracy);
                            let finalHtml = t.gps_locked_html || `Akurasi Radius: <b>±${accStr} meter</b><br><br>{addr}`;
                            finalHtml = finalHtml.replace('{acc}', accStr).replace('{addr}', addressName || 'Koordinat Anda berhasil didapatkan dengan presisi tinggi.');
                            
                            Swal.fire({
                                icon: 'success',
                                title: t.gps_locked_title || 'Lokasi Super Akurat Terkunci!',
                                html: finalHtml,
                                confirmButtonColor: '#16a34a'
                            });
                        }
                    } else {
                        if (btnText) btnText.innerText = t.gps_failed_btn || "Gagal Ambil GPS (Isi Manual)";
                        if (typeof Swal !== 'undefined') {
                            Swal.fire({
                                icon: 'error',
                                title: t.gps_failed_title || 'Sinyal GPS Lemah/Mati',
                                html: t.gps_failed_html || '<b>Tidak bisa mendapatkan lokasi terkini yang akurat.</b><br><br>Pastikan GPS HP menyala (mode Akurasi Tinggi) dan Anda tidak berada di ruangan tertutup rapat.',
                                confirmButtonColor: '#e53e3e'
                            });
                        }
                    }
                };

                watchId = navigator.geolocation.watchPosition(
                    (position) => {
                        if (!bestPosition || position.coords.accuracy < bestPosition.coords.accuracy) {
                            bestPosition = position;
                        }
                        if (bestPosition.coords.accuracy <= 15) {
                            processBestPosition();
                        }
                    },
                    (error) => {
                        console.warn("GPS Watch Error:", error);
                        if (!bestPosition) {
                            processBestPosition();
                        }
                    },
                    { enableHighAccuracy: true, maximumAge: 0, timeout: 10000 }
                );

                timeoutId = setTimeout(() => {
                    processBestPosition();
                }, 8000);

            } else {
                if (btnText) btnText.innerText = t.gps_unsupported || "GPS Tidak Didukung Browser";
                if (typeof Swal !== 'undefined') Swal.close();
            }
        }

        // Fungsi utilitas untuk mengkompresi gambar sebelum dikirim ke DB (Mencegah Database Penuh/Lemot)
        function compressImage(file, maxWidth = 600) {
            return new Promise((resolve, reject) => {
                const reader = new FileReader();
                reader.readAsDataURL(file);
                reader.onload = function (event) {
                    const img = new Image();
                    img.src = event.target.result;
                    img.onload = function () {
                        const canvas = document.createElement('canvas');
                        let width = img.width;
                        let height = img.height;
                        if (width > height) {
                            if (width > maxWidth) {
                                height *= maxWidth / width;
                                width = maxWidth;
                            }
                        } else {
                            if (height > maxWidth) {
                                width *= maxWidth / height;
                                height = maxWidth;
                            }
                        }
                        canvas.width = width;
                        canvas.height = height;
                        const ctx = canvas.getContext('2d');
                        ctx.drawImage(img, 0, 0, width, height);
                        // Convert ke JPEG dengan kualitas 60%
                        resolve(canvas.toDataURL('image/jpeg', 0.6));
                    };
                    img.onerror = reject;
                };
                reader.onerror = reject;
            });
        }

        // Fungsi Khusus Kompresi Gambar Upload Admin (Produk, Varian, Banner)
        function compressUploadedImage(file, qualitySetting) {
            return new Promise((resolve, reject) => {
                const reader = new FileReader();
                reader.readAsDataURL(file);
                reader.onload = function(event) {
                    const img = new Image();
                    img.src = event.target.result;
                    img.onload = function() {
                        let maxWidth = 800;
                        let quality = 0.7;

                        if (qualitySetting === 'low') {
                            maxWidth = 480;
                            quality = 0.5;
                        } else if (qualitySetting === 'medium') {
                            maxWidth = 800;
                            quality = 0.7;
                        } else if (qualitySetting === 'high') {
                            maxWidth = 1200; // Dibatasi di 1200px agar base64 text tidak over-limit di database
                            quality = 0.85;
                        }

                        const canvas = document.createElement('canvas');
                        let width = img.width;
                        let height = img.height;

                        if (width > height) {
                            if (width > maxWidth) {
                                height *= maxWidth / width;
                                width = maxWidth;
                            }
                        } else {
                            if (height > maxWidth) {
                                width *= maxWidth / height;
                                height = maxWidth;
                            }
                        }

                        canvas.width = width;
                        canvas.height = height;
                        const ctx = canvas.getContext('2d');
                        ctx.drawImage(img, 0, 0, width, height);
                        
                        // Deteksi cerdas: Jika asli PNG, gunakan format WebP untuk mempertahankan transparansi (background bolong)
                        let mimeType = 'image/jpeg';
                        if (file.type === 'image/png' || file.type === 'image/webp') {
                            mimeType = 'image/webp';
                        }

                        resolve(canvas.toDataURL(mimeType, quality));
                    };
                    img.onerror = reject;
                };
                reader.onerror = reject;
            });
        }

        async function submitOrderWA() {
            const t = translations[currentLang] || translations['tl'];
            
            if (cart.length === 0) {
                Swal.fire({ icon: 'warning', title: t.swal_cart_empty || 'Kariñu Mamuk', text: t.swal_cart_empty_msg || 'Silakan pilih produk terlebih dahulu!' });
                return;
            }

            const name = document.getElementById('buyer-name').value.trim();
            const address = document.getElementById('buyer-address').value.trim();
            const gpsUrl = document.getElementById('buyer-gps-url').value;
            const buyerLat = parseFloat(document.getElementById('buyer-lat').value) || -8.556856;
            const buyerLng = parseFloat(document.getElementById('buyer-lng').value) || 125.560314;
            const paymentMethod = document.getElementById('checkout-payment-method').value;
            const expedition = document.getElementById('checkout-expedition').value;

            if (!name || !address) {
                Swal.fire({ icon: 'warning', title: t.swal_data_incomplete || 'Data Inkompletu', text: t.swal_data_incomplete_msg || 'Isi Nama dan Alamat Rumah Anda!' });
                return;
            }

            // PAY-FIRST PROOF VALIDATION & IMAGE COMPRESSION:
            const proofBox = document.getElementById('checkout-proof-box');
            const proofInput = document.getElementById('buyer-payment-proof');
            const proofFile = proofInput ? proofInput.files[0] : null;
            let base64Proof = null;

            if (proofBox && !proofBox.classList.contains('hidden')) {
                if (!proofFile) {
                    const warnMsg = t.proof_required_warn || "Favór anexa foto komprovativo pagamentu uluk!";
                    Swal.fire({ icon: 'warning', title: t.swal_proof_req || 'Komprovativo Pagamentu Wajib', text: warnMsg });
                    return;
                }
                
                Swal.fire({ title: t.swal_process_pay || 'Memproses Pembayaran...', text: t.swal_process_pay_msg || 'Mengkompresi dan menyimpan foto bukti transfer...', allowOutsideClick: false, didOpen: () => { Swal.showLoading(); } });
                try {
                    base64Proof = await compressImage(proofFile, 600);
                } catch(e) {
                    console.error("Image compression error:", e);
                    Swal.fire({ icon: 'error', title: 'Gagal', text: 'Gagal memproses foto bukti pembayaran.' });
                    return;
                }
            }

            const randomCode = Math.floor(1000 + Math.random() * 9000);
            const orderCode = `#SERP-${randomCode}`;

            let totalAmount = 0;
            cart.forEach(item => { totalAmount += (item.price * item.qty); });

            // TRIK TANPA UBAH DATABASE: Sisipkan string Base64 Bukti ke dalam kolom payment_method agar tersimpan aman
            let finalPaymentMethod = paymentMethod;
            if (base64Proof) {
                finalPaymentMethod = paymentMethod + " || PROOF:" + base64Proof;
            }

            const orderPayload = {
                order_code: orderCode,
                buyer_name: name,
                buyer_address: address,
                gps_location: gpsUrl,
                buyer_lat: buyerLat,
                buyer_lng: buyerLng,
                payment_method: finalPaymentMethod,
                expedition: expedition,
                items: cart,
                total_price: totalAmount,
                order_currency: currentCurrency,
                status: 'Diproses'
            };

            if (!isCanvasPreview && supabaseClient) {
                try {
                    await supabaseClient.from('orders').insert([orderPayload]);
                } catch(e) { console.warn("Order save notice:", e); }
            } else {
                globalOrders.unshift({ ...orderPayload, id: Date.now(), created_at: new Date().toISOString() });
            }

            const baseUrl = window.location.href.split('?')[0].split('#')[0];
            const trackingUrl = `${baseUrl}?track=${encodeURIComponent(orderCode)}`;

            let text = `*${t.wa_co_header || 'PEDIDU FOUN (CHECKOUT)'} - ${shopSettings.brandName.toUpperCase()}*\n`;
            text += `----------------------------------------\n`;
            text += `🎫 *${t.wa_co_code || 'KODE PEDIDU'}:* *${orderCode}*\n`;
            text += `👤 *${t.wa_co_name || 'Naran'}:* ${name}\n`;
            text += `🏠 *${t.wa_co_addr || 'Enderesu'}:* ${address}\n`;
            text += `💳 *${t.wa_co_pay || 'Selu (Pembayaran)'}:* ${paymentMethod}\n`;
            if (proofFile) {
                text += `📸 *${t.wa_co_proof || 'Komprovativo Pagamentu'}:* ${t.wa_co_attached || 'Anexadu'} (${proofFile.name})\n`;
            }
            text += `🚚 *${t.wa_co_courier || 'Ekspedisi / Kurir'}:* ${expedition}\n`;
            if (gpsUrl) {
                if (clientLocationAddressName) {
                    text += `📍 *${t.wa_inq_loc || 'Naran Lokasi (Maps)'}:* ${clientLocationAddressName}\n`;
                }
                text += `🗺 *${t.wa_inq_route || 'Rute GPS Pengiriman'}:* ${gpsUrl}\n`;
            }
            text += `----------------------------------------\n`;
            text += `📦 *${t.wa_co_items || 'RINCIAN SASAN'}:*\n`;

            cart.forEach((item, i) => {
                const sub = item.price * item.qty;
                text += `${i+1}. *${item.title}*\n`;
                if (item.variant !== 'Default') {
                    text += `   • ${t.wa_inq_var ? t.wa_inq_var.split('/')[0] : 'Varian'}: ${item.variant}\n`;
                }
                text += `   • ${t.wa_co_qty || 'Qty'}: ${item.qty} x ${formatPrice(item.price)} = ${formatPrice(sub)}\n`;
            });

            text += `----------------------------------------\n`;
            text += `💰 *${t.wa_co_total || 'TOTAL PEDIDU'}:* *${formatPrice(totalAmount)}*\n`;
            text += `----------------------------------------\n`;
            text += `🌐 *${t.wa_co_track || 'Link Live Tracking Pedidu'}:* ${trackingUrl}\n`;
            text += `----------------------------------------\n`;
            if (proofFile) {
                text += `⚠️ *${t.wa_co_note || 'NOTA'}:* ${t.wa_co_note_msg || "Komprovativo pagamentu mós haruka iha chat WhatsApp ne'e."}\n`;
            }
            text += `${t.wa_co_closing || 'Obrigado barak! (Direktementu husi Web App)'}`;

            text = text.replace(/&#[0-9]+;?/g, '').replace(/\uFE0F/g, '');

            const waUrl = `https://api.whatsapp.com/send?phone=67074026697&text=${encodeURIComponent(text)}`;
            
            cart = [];
            updateCartBadge();
            closeCartModal();

            Swal.fire({
                icon: 'success',
                title: t.swal_order_success || 'Pedidu Ne\'e Rejista Ona!',
                text: (t.swal_order_success_msg || `Kode Pedidu Anda: {code}. Silakan kirim pesan & lampirkan foto bukti pembayaran di WhatsApp.`).replace('{code}', orderCode),
                confirmButtonText: t.swal_btn_send_wa || 'Kirim via WhatsApp',
                confirmButtonColor: '#16a34a'
            }).then(() => {
                window.open(waUrl, '_blank');
            });
        }

        function openTrackingModal() {
            document.getElementById('tracking-modal').classList.remove('hidden');
        }

        function closeTrackingModal() {
            document.getElementById('tracking-modal').classList.add('hidden');
        }

        async function searchOrderTracking(isRefresh = false) {
            const inputCode = document.getElementById('tracking-code-input').value.trim().toUpperCase();
            if (!inputCode) {
                Swal.fire({ icon: 'warning', title: 'Perhatian', text: 'Masukkan Kode Pedidu!' });
                return;
            }

            if (isRefresh && typeof Swal !== 'undefined') {
                Swal.fire({
                    title: 'Segarkan Status...',
                    toast: true,
                    position: 'top-end',
                    showConfirmButton: false,
                    timer: 1200
                });
            }

            let foundOrder = null;

            if (!isCanvasPreview && supabaseClient) {
                try {
                    const { data, error } = await supabaseClient.from('orders').select('*').eq('order_code', inputCode).single();
                    if (data) foundOrder = data;
                } catch(e) { console.warn("Tracking fetch error:", e); }
            }

            if (!foundOrder) {
                foundOrder = globalOrders.find(o => o.order_code && o.order_code.toUpperCase() === inputCode);
            }

            if (!foundOrder) {
                Swal.fire({ icon: 'error', title: 'Pedidu La Hetan', text: 'Kode Pedidu tidak ditemukan di sistem.' });
                return;
            }

            activeTrackedOrder = foundOrder;

            document.getElementById('tracking-empty-box').classList.add('hidden');
            document.getElementById('tracking-result-box').classList.remove('hidden');

            document.getElementById('track-order-code').innerText = foundOrder.order_code;
            document.getElementById('track-buyer-name').innerText = foundOrder.buyer_name;
            
            let displayPayment = foundOrder.payment_method || 'COD';
            let proofBase64 = null;
            if (displayPayment.includes(' || PROOF:')) {
                const parts = displayPayment.split(' || PROOF:');
                displayPayment = parts[0];
                proofBase64 = parts[1];
            }
            document.getElementById('track-payment').innerText = `${displayPayment} (${foundOrder.expedition})`;
            
            const proofContainer = document.getElementById('track-proof-container');
            if (proofContainer) {
                if (proofBase64) {
                    proofContainer.classList.remove('hidden');
                } else {
                    proofContainer.classList.add('hidden');
                }
            }

            const badge = document.getElementById('track-status-badge');
            const status = foundOrder.status || 'Diproses';
            badge.innerText = status;

            if (status === 'Selesai' || status === "To'o Ona") {
                badge.className = "bg-green-600 text-white font-extrabold text-xs px-2.5 py-1 rounded-full shadow-sm";
            } else if (status === 'Dikirim' || status === 'Envia') {
                badge.className = "bg-amber-500 text-white font-extrabold text-xs px-2.5 py-1 rounded-full shadow-sm";
            } else {
                badge.className = "bg-blue-600 text-white font-extrabold text-xs px-2.5 py-1 rounded-full shadow-sm";
            }

            const steps = [1, 2, 3, 4];
            steps.forEach(s => {
                const stepEl = document.getElementById(`step-${s}`);
                if (stepEl) {
                    stepEl.classList.remove('text-serprima');
                    const circle = stepEl.querySelector('div');
                    if (circle) {
                        circle.className = "w-7 h-7 mx-auto bg-gray-200 text-gray-600 rounded-full flex items-center justify-center text-xs";
                    }
                }
            });

            let activeStep = 1;
            if (status === 'Diproses') activeStep = 2;
            if (status === 'Dikirim' || status === 'Envia') activeStep = 3;
            if (status === 'Selesai' || status === "To'o Ona") activeStep = 4;

            for (let i = 1; i <= activeStep; i++) {
                const stepEl = document.getElementById(`step-${i}`);
                if (stepEl) {
                    stepEl.classList.add('text-serprima');
                    const circle = stepEl.querySelector('div');
                    if (circle) {
                        circle.className = "w-7 h-7 mx-auto bg-serprima text-white rounded-full flex items-center justify-center text-xs shadow";
                    }
                }
            }

            setTimeout(() => {
                const storeLat = -8.556856; 
                const storeLng = 125.560314;
                const buyerLat = parseFloat(foundOrder.buyer_lat) || -8.558000;
                const buyerLng = parseFloat(foundOrder.buyer_lng) || 125.570000;

                if (leafletMapInstance) {
                    leafletMapInstance.remove();
                }

                leafletMapInstance = L.map('tracking-leaflet-map').setView([storeLat, storeLng], 13);

                L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                    maxZoom: 19,
                    attribution: '© OpenStreetMap'
                }).addTo(leafletMapInstance);

                const storeMarker = L.marker([storeLat, storeLng]).addTo(leafletMapInstance);
                storeMarker.bindPopup(`<b>🏪 Loja ${shopSettings.brandName} Dili</b><br>Pusat Pengiriman`).openPopup();

                const buyerMarker = L.marker([buyerLat, buyerLng]).addTo(leafletMapInstance);
                buyerMarker.bindPopup(`<b>📍 ${foundOrder.buyer_name}</b><br>${foundOrder.buyer_address}`);

                const latlngs = [
                    [storeLat, storeLng],
                    [buyerLat, buyerLng]
                ];
                const polyline = L.polyline(latlngs, { color: shopSettings.themeColor || '#e53e3e', weight: 4, dashArray: '8, 8' }).addTo(leafletMapInstance);

                leafletMapInstance.fitBounds(polyline.getBounds(), { padding: [30, 30] });
            }, 200);
        }

        const receiptI18n = {
            tl: {
                receiptTitle: "NOTA PEDIDU",
                subTitle: "Sosa Fasil, Lais no Seguru • Dili, Timor-Leste",
                dateLbl: "Data Pedidu:",
                dateShortLbl: "Data:",
                statusLbl: "Status:",
                statusShortLbl: "Sts:",
                customerLbl: "Naran Kliante:",
                customerShortLbl: "Kliante:",
                addressLbl: "Enderesu:",
                addressShortLbl: "Enderesu:",
                paymentLbl: "Pagamamentu:",
                paymentShortLbl: "Selu:",
                courierLbl: "Kurir / Ekspedisaun:",
                courierShortLbl: "Kurir:",
                gpsLbl: "Ruta GPS Mapa:",
                gpsAvailable: "Iha Ona (Área Dili)",
                gpsManual: "Preenxe Manual",
                itemsHeader: "DETALLU SASAN:",
                colNo: "No.",
                colItem: "Produtu & Variasaun",
                colQty: "Ktd",
                colPrice: "Presu",
                colSubtotal: "Subtotal",
                totalLbl: "TOTAL PEDIDU:",
                totalShortLbl: "TOTAL:",
                signCustomer: "Kliante (Sosa-na'in)",
                signAdmin: "Sentru Loja Dili",
                thanksMsg: "Obrigadu barak ba sosa!"
            },
            id: {
                receiptTitle: "NOTA PESANAN",
                subTitle: "Belanja Mudah, Cepat & Aman • Dili, Timor-Leste",
                dateLbl: "Tanggal Pesanan:",
                dateShortLbl: "Tgl:",
                statusLbl: "Status:",
                statusShortLbl: "Sts:",
                customerLbl: "Nama Pembeli:",
                customerShortLbl: "Pelanggan:",
                addressLbl: "Alamat:",
                addressShortLbl: "Alamat:",
                paymentLbl: "Pembayaran:",
                paymentShortLbl: "Bayar:",
                courierLbl: "Kurir / Ekspedisi:",
                courierShortLbl: "Kurir:",
                gpsLbl: "Rute GPS Map:",
                gpsAvailable: "Tersedia (Area Dili)",
                gpsManual: "Isi Manual",
                itemsHeader: "RINCIAN BARANG:",
                colNo: "No",
                colItem: "Item / Produk & Varian",
                colQty: "Qty",
                colPrice: "Harga",
                colSubtotal: "Subtotal",
                totalLbl: "TOTAL PESANAN:",
                totalShortLbl: "TOTAL:",
                signCustomer: "Pelanggan (Pembeli)",
                signAdmin: "Pusat Toko Dili",
                thanksMsg: "Terima kasih banyak atas pembelian Anda!"
            },
            en: {
                receiptTitle: "ORDER RECEIPT",
                subTitle: "Easy, Fast & Safe Shopping • Dili, Timor-Leste",
                dateLbl: "Order Date:",
                dateShortLbl: "Date:",
                statusLbl: "Status:",
                statusShortLbl: "Sts:",
                customerLbl: "Customer Name:",
                customerShortLbl: "Customer:",
                addressLbl: "Address:",
                addressShortLbl: "Address:",
                paymentLbl: "Payment Method:",
                paymentShortLbl: "Pay:",
                courierLbl: "Courier / Shipping:",
                courierShortLbl: "Courier:",
                gpsLbl: "GPS Route Map:",
                gpsAvailable: "Available (Dili Area)",
                gpsManual: "Manual Input",
                itemsHeader: "ORDER ITEMS:",
                colNo: "No",
                colItem: "Item / Product & Variant",
                colQty: "Qty",
                colPrice: "Price",
                colSubtotal: "Subtotal",
                totalLbl: "TOTAL ORDER:",
                totalShortLbl: "TOTAL:",
                signCustomer: "Customer / Buyer",
                signAdmin: "Dili Store Center",
                thanksMsg: "Thank you very much for your purchase!"
            },
            pt: {
                receiptTitle: "FATURA DE ENCOMENDA",
                subTitle: "Compras Fáceis, Rápidas e Seguras • Dili, Timor-Leste",
                dateLbl: "Data do Pedido:",
                dateShortLbl: "Data:",
                statusLbl: "Estado:",
                statusShortLbl: "Est:",
                customerLbl: "Nome do Cliente:",
                customerShortLbl: "Cliente:",
                addressLbl: "Endereço:",
                addressShortLbl: "Endereço:",
                paymentLbl: "Método de Pagamento:",
                paymentShortLbl: "Pagam.:",
                courierLbl: "Transportadora:",
                courierShortLbl: "Transp.:",
                gpsLbl: "Rota GPS Mapa:",
                gpsAvailable: "Disponível (Área Dili)",
                gpsManual: "Manual",
                itemsHeader: "DETALHES DOS ITENS:",
                colNo: "Nº",
                colItem: "Item / Produto e Variante",
                colQty: "Qtd",
                colPrice: "Preço",
                colSubtotal: "Subtotal",
                totalLbl: "TOTAL DO PEDIDO:",
                totalShortLbl: "TOTAL:",
                signCustomer: "Cliente / Comprador",
                signAdmin: "Centro Loja Dili",
                thanksMsg: "Muito obrigado pela sua compra!"
            }
        };

        function generatePrintableReceiptHtml(order, mode = 'a4') {
            if (!order) return '';

            const lang = currentLang || 'tl';
            const r = receiptI18n[lang] || receiptI18n['tl'];

            const dateStr = order.created_at ? new Date(order.created_at).toLocaleString('id-ID') : new Date().toLocaleString('id-ID');
            let itemsRows = '';
            let total = 0;
            const items = order.items || [];

            let statusDisplay = order.status || 'Diproses';
            if (statusDisplay === 'Diproses') {
                statusDisplay = (translations[lang] && translations[lang].step_process) || statusDisplay;
            } else if (statusDisplay === 'Dikirim' || statusDisplay === 'Envia') {
                statusDisplay = (translations[lang] && translations[lang].step_shipped) || statusDisplay;
            } else if (statusDisplay === 'Selesai' || statusDisplay === "To'o Ona") {
                statusDisplay = (translations[lang] && translations[lang].step_arrived) || statusDisplay;
            }

            // Mencegah kode Base64 gambar ikut tercetak di Invoice
            let safePaymentMethod = order.payment_method || 'COD';
            if (safePaymentMethod.includes(' || PROOF:')) {
                safePaymentMethod = safePaymentMethod.split(' || PROOF:')[0];
            }

            const variantLabel = lang === 'en' ? 'Variant:' : (lang === 'pt' ? 'Variante:' : (lang === 'tl' ? 'Variasaun:' : 'Varian:'));

            items.forEach((item, idx) => {
                const sub = (parseFloat(item.price) || 0) * (parseInt(item.qty) || 1);
                total += sub;

                if (mode === 'a4') {
                    itemsRows += `
                        <tr>
                            <td style="padding: 10px; border-bottom: 1px solid #e2e8f0; text-align: center;">${idx + 1}</td>
                            <td style="padding: 10px; border-bottom: 1px solid #e2e8f0;">
                                <div style="font-weight: bold; color: #1e293b;">${item.title || 'Produk'}</div>
                                ${item.variant && item.variant !== 'Default' ? `<div style="font-size: 11px; color: ${shopSettings.themeColor}; font-weight: 600;">${variantLabel} ${item.variant}</div>` : ''}
                            </td>
                            <td style="padding: 10px; border-bottom: 1px solid #e2e8f0; text-align: center;">${item.qty || 1}</td>
                            <td style="padding: 10px; border-bottom: 1px solid #e2e8f0; text-align: right;">${formatPrice(item.price)}</td>
                            <td style="padding: 10px; border-bottom: 1px solid #e2e8f0; text-align: right; font-weight: bold; color: #1e293b;">${formatPrice(sub)}</td>
                        </tr>
                    `;
                } else {
                    itemsRows += `
                        <div style="margin-bottom: 6px;">
                            <div style="font-weight: bold; font-size: 12px; word-break: break-word;">${item.title || 'Produk'}</div>
                            ${item.variant && item.variant !== 'Default' ? `<div style="font-size: 10px; color: #333;">[${item.variant}]</div>` : ''}
                            <div style="display: flex; justify-content: space-between; font-size: 11px; margin-top: 2px;">
                                <span>${item.qty || 1} x ${formatPrice(item.price)}</span>
                                <span style="font-weight: bold;">${formatPrice(sub)}</span>
                            </div>
                        </div>
                    `;
                }
            });

            const displayTotal = formatPrice(order.total_price || total);
            const brandTitleUpper = shopSettings.brandName ? shopSettings.brandName.toUpperCase() : 'SERPRIMA ONLINE SHOP';

            if (mode === 'thermal') {
                return `
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset="utf-8">
                    <title></title>
                    <style>
                        @page { margin: 0; size: auto; }
                        * { box-sizing: border-box; }
                        body {
                            font-family: 'Courier New', Courier, monospace;
                            color: #000000;
                            background: #ffffff;
                            margin: 0;
                            padding: 5mm;
                        }
                        .view-thermal {
                            width: 100%;
                            max-width: 80mm;
                            margin: 0 auto;
                            background: #ffffff;
                            padding: 10px 5px;
                            font-size: 12px;
                            line-height: 1.35;
                        }
                        .thermal-center { text-align: center; }
                        .thermal-divider { border-top: 1px dashed #000; margin: 8px 0; }
                        .thermal-flex { display: flex; justify-content: space-between; font-size: 11px; }

                        @media print {
                            body { padding: 0; margin: 0; }
                            .view-thermal { width: 100%; max-width: 80mm; padding: 0; }
                        }
                    </style>
                </head>
                <body>
                    <div class="view-thermal">
                        <div class="thermal-center">
                            ${shopSettings.brandLogoUrl ? `<img src="${shopSettings.brandLogoUrl}" style="max-height: 45px; max-width: 160px; margin-bottom: 4px; filter: grayscale(100%); object-fit: contain;"><br>` : ''}
                            <div style="font-weight: bold; font-size: 14px; text-transform: uppercase;">${brandTitleUpper}</div>
                            <div>Dili, Timor-Leste</div>
                            <div>WA: +670 74026697</div>
                        </div>

                        <div class="thermal-divider"></div>

                        <div>
                            <div style="font-weight: bold; font-size: 13px;">${r.receiptTitle}: ${order.order_code || '#SERP'}</div>
                            <div class="thermal-flex">
                                <span>${r.dateShortLbl} ${dateStr}</span>
                                <span>${r.statusShortLbl} ${statusDisplay}</span>
                            </div>
                            <div style="margin-top: 4px;">
                                <b>${r.customerShortLbl}</b> ${order.buyer_name || '-'}<br>
                                <b>${r.addressShortLbl}</b> ${order.buyer_address || '-'}<br>
                                <b>${r.paymentShortLbl}</b> ${safePaymentMethod}<br>
                                <b>${r.courierShortLbl}</b> ${order.expedition || 'Kurir Toko'}
                            </div>
                        </div>

                        <div class="thermal-divider"></div>

                        <div style="font-weight: bold; margin-bottom: 6px;">${r.itemsHeader}</div>
                        ${itemsRows}

                        <div class="thermal-divider"></div>

                        <div class="thermal-flex" style="font-weight: bold; font-size: 13px;">
                            <span>${r.totalShortLbl}</span>
                            <span>${displayTotal}</span>
                        </div>

                        <div class="thermal-divider"></div>

                        <div class="thermal-center" style="font-size: 11px; margin-top: 10px;">
                            ${r.thanksMsg}<br>
                            *** ${brandTitleUpper} ***<br>
                            ${shopSettings.copyrightText || 'Serprima Unipessoal, Lda'}<br>
                            ${shopSettings.systemCraftedText || 'System Crafted by DigitalNetCare @copyright'}
                        </div>
                    </div>
                </body>
                </html>
                `;
            }

            return `
            <!DOCTYPE html>
            <html>
            <head>
                <meta charset="utf-8">
                <title></title>
                <style>
                    @page { margin: 0; size: auto; }
                    * { box-sizing: border-box; }
                    body {
                        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                        color: #1e293b;
                        background: #ffffff;
                        margin: 0;
                        padding: 12mm 15mm;
                    }
                    .view-a4 {
                        max-width: 760px;
                        margin: 0 auto;
                        background: #ffffff;
                        padding: 10px;
                    }
                    .a4-header-grid {
                        width: 100%;
                        display: flex;
                        justify-content: space-between;
                        align-items: flex-start;
                        margin-bottom: 24px;
                        padding-bottom: 16px;
                        border-bottom: 2px solid #f1f5f9;
                    }
                    .a4-title-box {
                        text-align: right;
                        min-width: 220px;
                    }
                    .a4-order-code {
                        font-size: 20px;
                        font-weight: 900;
                        color: ${shopSettings.themeColor};
                        margin-top: 4px;
                        white-space: nowrap;
                        letter-spacing: -0.5px;
                    }
                    .brand-title {
                        font-size: 22px;
                        font-weight: 900;
                        color: ${shopSettings.themeColor};
                        margin: 0;
                        white-space: nowrap;
                    }
                    .brand-sub {
                        font-size: 12px;
                        color: #64748b;
                        margin-top: 3px;
                    }
                    .badge-status {
                        display: inline-block;
                        padding: 4px 12px;
                        background-color: #22c55e;
                        color: #ffffff;
                        font-weight: bold;
                        border-radius: 20px;
                        font-size: 11px;
                        text-transform: uppercase;
                    }
                    .info-box {
                        background: #f8fafc;
                        border-radius: 10px;
                        padding: 16px;
                        margin-bottom: 20px;
                        border: 1px solid #e2e8f0;
                    }
                    .info-grid {
                        width: 100%;
                        font-size: 12px;
                        border-collapse: collapse;
                    }
                    .info-grid td {
                        padding: 5px 4px;
                        vertical-align: top;
                    }
                    .items-table {
                        width: 100%;
                        border-collapse: collapse;
                        margin-bottom: 20px;
                        font-size: 13px;
                    }
                    .items-table th {
                        background: #f1f5f9;
                        padding: 10px;
                        text-align: left;
                        border-bottom: 2px solid #cbd5e1;
                        font-size: 11px;
                        text-transform: uppercase;
                        color: #475569;
                    }
                    .total-box {
                        text-align: right;
                        font-size: 18px;
                        font-weight: 900;
                        color: ${shopSettings.themeColor};
                        padding: 16px 0;
                        border-top: 2px solid #e2e8f0;
                    }

                    @media print {
                        body { padding: 10mm; margin: 0; }
                        .view-a4 { max-width: 100%; width: 100%; padding: 0; }
                    }
                </style>
            </head>
            <body>
                <div class="view-a4">
                    <div class="a4-header-grid">
                        <div class="brand-box" style="display: flex; align-items: center; gap: 12px;">
                            ${shopSettings.brandLogoUrl ? `<img src="${shopSettings.brandLogoUrl}" style="max-height: 48px; max-width: 140px; object-fit: contain; vertical-align: middle; flex-shrink: 0;">` : ''}
                            <div style="display: flex; flex-direction: column; justify-content: center;">
                                <h1 class="brand-title" style="margin: 0; line-height: 1.1;">${brandTitleUpper}</h1>
                                <div class="brand-sub" style="margin-top: 3px; line-height: 1.2;">${r.subTitle}</div>
                            </div>
                        </div>
                        <div class="a4-title-box">
                            <div class="a4-order-code">${order.order_code || '#SERP'}</div>
                            <div style="margin-top: 6px;"><span class="badge-status">${statusDisplay}</span></div>
                        </div>
                    </div>

                    <div class="info-box">
                        <table class="info-grid">
                            <tr>
                                <td style="width: 50%;">
                                    <b>${r.dateLbl}</b> ${dateStr}<br>
                                    <b>${r.customerLbl}</b> ${order.buyer_name || '-'}<br>
                                    <b>${r.addressLbl}</b> ${order.buyer_address || '-'}
                                </td>
                                <td style="width: 50%;">
                                    <b>${r.paymentLbl}</b> ${safePaymentMethod}<br>
                                    <b>${r.courierLbl}</b> ${order.expedition || 'Kurir Toko'}<br>
                                    ${order.gps_location ? `<b>${r.gpsLbl}</b> <a href="${order.gps_location}" target="_blank" style="color: ${shopSettings.themeColor}; font-weight: bold;">${r.gpsAvailable}</a>` : `<b>${r.gpsLbl}</b> ${r.gpsManual}`}
                                </td>
                            </tr>
                        </table>
                    </div>

                    <div style="font-weight: bold; font-size: 13px; margin-bottom: 8px; text-transform: uppercase; color: #475569;">${r.itemsHeader}</div>
                    <table class="items-table">
                        <thead>
                            <tr>
                                <th style="width: 40px; text-align: center;">${r.colNo}</th>
                                <th>${r.colItem}</th>
                                <th style="width: 50px; text-align: center;">${r.colQty}</th>
                                <th style="width: 100px; text-align: right;">${r.colPrice}</th>
                                <th style="width: 110px; text-align: right;">${r.colSubtotal}</th>
                            </tr>
                        </thead>
                        <tbody>
                            ${itemsRows}
                        </tbody>
                    </table>

                    <div class="total-box">
                        ${r.totalLbl} ${displayTotal}
                    </div>

                    <div style="margin-top: 30px; display: flex; justify-content: space-between; text-align: center; font-size: 11px; color: #64748b;">
                        <div style="width: 200px;">
                            <p style="margin-bottom: 50px;">${r.signCustomer}</p>
                            <p style="border-top: 1px solid #cbd5e1; padding-top: 4px; font-weight: bold;">( ${order.buyer_name || '....................'} )</p>
                        </div>
                        <div style="width: 200px;">
                            <p style="margin-bottom: 50px;">${r.signAdmin}</p>
                            <p style="border-top: 1px solid #cbd5e1; padding-top: 4px; font-weight: bold;">( ${shopSettings.brandName} )</p>
                        </div>
                    </div>

                    <div style="margin-top: 25px; text-align: center; font-size: 11px; color: #94a3b8; border-top: 1px solid #f1f5f9; padding-top: 10px;">
                        ${r.thanksMsg}<br>
                        ${shopSettings.copyrightText || '@Serprima Unipessoal, Lda'} | ${shopSettings.systemCraftedText || 'System Crafted by DigitalNetCare @copyright'}
                    </div>
                </div>
            </body>
            </html>
            `;
        }

        function executePrint(htmlContent) {
            let printWindow = null;
            try {
                // Mencoba membuka di window pop-up baru
                printWindow = window.open('', '_blank', 'width=850,height=900');
            } catch (e) {
                console.warn("Pop-up window diblokir, menggunakan iframe fallback.", e);
            }

            if (printWindow) {
                printWindow.document.open();
                printWindow.document.write(htmlContent);
                printWindow.document.close();
                // Tunggu CSS dan font merender sebelum memanggil print API
                setTimeout(() => {
                    printWindow.focus();
                    printWindow.print();
                }, 800);
            } else {
                // Iframe Fallback: Untuk browser dengan Pop-up Blocker ketat atau dalam Iframe/Canvas sandboxed
                const iframe = document.createElement('iframe');
                iframe.style.position = 'absolute';
                iframe.style.width = '0px';
                iframe.style.height = '0px';
                iframe.style.border = 'none';
                document.body.appendChild(iframe);
                
                const doc = iframe.contentWindow ? iframe.contentWindow.document : iframe.contentDocument;
                doc.open();
                doc.write(htmlContent);
                doc.close();
                
                // Menunggu render, lalu memfokuskan kursor ke dalam iframe untuk memanggil dialog print
                setTimeout(() => {
                    iframe.contentWindow.focus();
                    iframe.contentWindow.print();
                    
                    // Bersihkan iframe dari background setelah dialog cetak selesai/ditutup
                    setTimeout(() => {
                        document.body.removeChild(iframe);
                    }, 3000);
                }, 800);
            }
        }

        function printCurrentTrackedOrder(mode = 'a4') {
            if (!activeTrackedOrder) {
                Swal.fire({ icon: 'warning', title: 'Perhatian', text: 'Cari kode pedidu Anda terlebih dahulu!' });
                return;
            }
            const htmlContent = generatePrintableReceiptHtml(activeTrackedOrder, mode);
            executePrint(htmlContent);
        }

        function printAdminOrder(orderCodeOrId, mode = 'a4') {
            let foundOrder = globalOrders.find(o => String(o.id) === String(orderCodeOrId) || o.order_code === orderCodeOrId);
            
            if (!foundOrder) {
                Swal.fire({ icon: 'error', title: 'Error', text: 'Data order tidak ditemukan.' });
                return;
            }
            const htmlContent = generatePrintableReceiptHtml(foundOrder, mode);
            executePrint(htmlContent);
        }

        function openAdminModal() {
            const modal = document.getElementById('admin-modal');
            modal.classList.remove('hidden');
            changeLanguage(currentLang);

            const hintPass = document.getElementById('admin-login-hint-pass');
            if (hintPass) hintPass.innerText = adminState.adminPass;

            if (adminState.isLoggedIn) {
                document.getElementById('admin-login-view').classList.add('hidden');
                document.getElementById('master-reset-view').classList.add('hidden');
                document.getElementById('admin-dashboard-view').classList.remove('hidden');
                
                updateAdminNameDisplay();

                renderAdminProductList();
                renderAdminMainImages();
                renderAdminVariantRows();
                renderAdminBannerImages();
                renderAdminPaymentMethods();
                renderAdminExpeditions();
                renderAdminCategories();
                if (document.getElementById('admin-brand-logo-url')) {
                    document.getElementById('admin-brand-logo-url').value = shopSettings.brandLogoUrl || '';
                    previewBrandLogoAdmin(shopSettings.brandLogoUrl || '');
                }
                loadAdminOrders();
            } else {
                document.getElementById('admin-login-view').classList.remove('hidden');
                document.getElementById('master-reset-view').classList.add('hidden');
                document.getElementById('admin-dashboard-view').classList.add('hidden');
            }
        }

        function closeAdminModal() {
            document.getElementById('admin-modal').classList.add('hidden');
        }

        function submitAdminLogin() {
            const idInput = document.getElementById('admin-id-input').value.trim().toLowerCase();
            const passInput = document.getElementById('admin-pass-input').value.trim();

            const validAdminId = (adminState.adminId || 'andredc').toLowerCase();

            if ((idInput === validAdminId || idInput === 'admin') && passInput === adminState.adminPass) {
                adminState.isLoggedIn = true;
                document.getElementById('admin-login-view').classList.add('hidden');
                document.getElementById('master-reset-view').classList.add('hidden');
                document.getElementById('admin-dashboard-view').classList.remove('hidden');

                updateAdminNameDisplay();

                renderAdminProductList();
                renderAdminMainImages();
                renderAdminVariantRows();
                renderAdminBannerImages();
                renderAdminPaymentMethods();
                renderAdminExpeditions();
                renderAdminCategories();
                loadAdminOrders();
                Swal.fire({
                    icon: 'success',
                    title: 'Login Berhasil!',
                    text: 'Selamat datang di Panel Admin Serprima',
                    toast: true,
                    position: 'bottom-end',
                    showConfirmButton: false,
                    timer: 2000
                });
            } else {
                Swal.fire({
                    icon: 'error',
                    title: 'Login Gagal',
                    text: 'ID Admin atau Password salah! Periksa kembali ID dan Password Anda.'
                });
            }
        }

        function logoutAdmin() {
            adminState.isLoggedIn = false;
            document.getElementById('admin-id-input').value = '';
            document.getElementById('admin-pass-input').value = '';
            document.getElementById('admin-dashboard-view').classList.add('hidden');
            document.getElementById('admin-login-view').classList.remove('hidden');
        }

        function handleAdminNavKey(e, nextElementId) {
            if (e.key === 'Enter') {
                e.preventDefault();
                const nextEl = document.getElementById(nextElementId);
                if (nextEl) {
                    if (nextEl.tagName === 'BUTTON') {
                        nextEl.click();
                    } else {
                        nextEl.focus();
                    }
                }
            }
        }

        function toggleMasterResetView(showMaster) {
            if (showMaster) {
                document.getElementById('admin-login-view').classList.add('hidden');
                document.getElementById('master-reset-view').classList.remove('hidden');
            } else {
                document.getElementById('master-reset-view').classList.add('hidden');
                document.getElementById('admin-login-view').classList.remove('hidden');
            }
        }

        function executeMasterReset() {
            const masterId = document.getElementById('master-id-input').value.trim().toLowerCase();
            const masterPass = document.getElementById('master-pass-input').value.trim();
            const newAdminId = document.getElementById('new-admin-id-input').value.trim();
            const newAdminPass = document.getElementById('new-admin-pass-input').value.trim();

            if (masterId === adminState.masterId.toLowerCase() && masterPass === adminState.masterPass) {
                if (!newAdminId || !newAdminPass) {
                    Swal.fire({ icon: 'warning', title: 'Perhatian', text: 'Masukkan ID Admin Baru & Password Baru!' });
                    return;
                }

                adminState.adminId = newAdminId;
                adminState.adminPass = newAdminPass;

                try {
                    localStorage.setItem('serprima_admin_id', newAdminId);
                    localStorage.setItem('serprima_admin_pass', newAdminPass);
                } catch(e) { console.warn("Local storage save error:", e); }

                const hintPass = document.getElementById('admin-login-hint-pass');
                if (hintPass) hintPass.innerText = newAdminPass;

                Swal.fire({
                    icon: 'success',
                    title: 'ID & Password Berhasil Direset!',
                    text: `ID Admin Baru: "${newAdminId}" dan Password Baru telah disimpan. Silakan login kembali.`
                });

                toggleMasterResetView(false);
                document.getElementById('master-id-input').value = '';
                document.getElementById('master-pass-input').value = '';
                document.getElementById('new-admin-id-input').value = '';
                document.getElementById('new-admin-pass-input').value = '';
            } else {
                Swal.fire({
                    icon: 'error',
                    title: 'Verifikasi Gagal',
                    text: 'ID Master atau Password Master Salah!'
                });
            }
        }

        function switchAdminTab(tabName) {
            const tabs = ['products', 'orders', 'currency', 'banner', 'social'];
            tabs.forEach(t => {
                const btn = document.getElementById(`tab-btn-${t}`);
                const content = document.getElementById(`tab-content-${t}`);
                if (t === tabName) {
                    if (btn) btn.className = "admin-tab-btn flex-auto p-2 sm:p-3 border-b-2 border-serprima text-serprima font-bold cursor-pointer transition text-center";
                    if (content) content.classList.remove('hidden');
                } else {
                    if (btn) btn.className = "admin-tab-btn flex-auto p-2 sm:p-3 border-b-2 border-transparent text-gray-600 hover:text-serprima hover:bg-gray-200 font-bold cursor-pointer transition text-center";
                    if (content) content.classList.add('hidden');
                }
            });
        }

        function applyOrderFilter(filterType) {
            currentOrderFilter = filterType;
            
            // Toggle visibility of custom date range box
            const customBox = document.getElementById('custom-date-range-box');
            if (customBox) {
                if (filterType === 'custom') {
                    customBox.classList.remove('hidden');
                } else {
                    customBox.classList.add('hidden');
                }
            }

            // Ubah warna tombol filter (Active vs Inactive)
            const filters = ['all', 'today', 'week', 'month', 'year', 'custom'];
            filters.forEach(f => {
                const btn = document.getElementById(`filter-btn-${f}`);
                if (btn) {
                    if (f === filterType) {
                        btn.className = "order-filter-btn px-3 py-1 rounded-full bg-serprima text-white transition whitespace-nowrap cursor-pointer shadow-sm";
                    } else {
                        btn.className = "order-filter-btn px-3 py-1 rounded-full bg-gray-200 text-gray-700 hover:bg-gray-300 transition whitespace-nowrap cursor-pointer";
                    }
                }
            });

            // Render ulang tabel berdasarkan filter baru
            renderAdminOrdersTable();
        }

        async function loadAdminOrders() {
            const tbody = document.getElementById('admin-orders-list-body');
            if (tbody) tbody.innerHTML = '<tr><td colspan="7" class="p-4 text-center text-gray-400"><i class="fa-solid fa-spinner fa-spin mr-2"></i> Mengambil data pesanan...</td></tr>';

            let orders = [];

            if (!isCanvasPreview && supabaseClient) {
                try {
                    const { data, error } = await supabaseClient.from('orders').select('*').order('created_at', { ascending: false });
                    if (data && data.length > 0) orders = data;
                } catch(e) { console.warn("Admin orders fetch error:", e); }
            }

            if (orders.length === 0 && globalOrders.length > 0) {
                orders = globalOrders;
            }

            globalOrders = orders; 
            renderAdminOrdersTable();
        }

        function filterAdminOrders() {
            renderAdminOrdersTable();
        }

        function clearAdminOrderSearch() {
            const input = document.getElementById('admin-order-search-input');
            if (input) {
                input.value = '';
                renderAdminOrdersTable();
            }
        }

        function renderAdminOrdersTable() {
            const tbody = document.getElementById('admin-orders-list-body');
            if (!tbody) return;
            tbody.innerHTML = '';

            const t = translations[currentLang] || translations['tl'];
            let filteredOrders = globalOrders;
            const now = new Date();
            
            if (currentOrderFilter !== 'all') {
                filteredOrders = globalOrders.filter(o => {
                    const orderDate = new Date(o.created_at);
                    if (currentOrderFilter === 'today') {
                        return orderDate.toDateString() === now.toDateString();
                    } else if (currentOrderFilter === 'week') {
                        const firstDayOfWeek = new Date(now);
                        firstDayOfWeek.setDate(now.getDate() - now.getDay());
                        firstDayOfWeek.setHours(0,0,0,0);
                        return orderDate >= firstDayOfWeek;
                    } else if (currentOrderFilter === 'month') {
                        return orderDate.getMonth() === now.getMonth() && orderDate.getFullYear() === now.getFullYear();
                    } else if (currentOrderFilter === 'year') {
                        return orderDate.getFullYear() === now.getFullYear();
                    } else if (currentOrderFilter === 'custom') {
                        const dateFromVal = document.getElementById('admin-date-from')?.value;
                        const dateToVal = document.getElementById('admin-date-to')?.value;
                        
                        if (dateFromVal && dateToVal) {
                            const startDate = new Date(dateFromVal + 'T00:00:00');
                            const endDate = new Date(dateToVal + 'T23:59:59');
                            return orderDate >= startDate && orderDate <= endDate;
                        } else if (dateFromVal) {
                            const startDate = new Date(dateFromVal + 'T00:00:00');
                            return orderDate >= startDate;
                        } else if (dateToVal) {
                            const endDate = new Date(dateToVal + 'T23:59:59');
                            return orderDate <= endDate;
                        }
                        return true;
                    }
                    return true;
                });
            }

            // FILTER KATA KUNCI PINTAR REAL-TIME (Kode Order #SERP, Nama Klien, Alamat, Status, Metode, Kurir, Barang)
            const searchQuery = document.getElementById('admin-order-search-input')?.value.toLowerCase().trim() || '';
            const clearBtn = document.getElementById('admin-order-search-clear-btn');
            
            if (clearBtn) {
                if (searchQuery.length > 0) clearBtn.classList.remove('hidden');
                else clearBtn.classList.add('hidden');
            }

            if (searchQuery) {
                const keywords = searchQuery.split(/\s+/);
                filteredOrders = filteredOrders.filter(o => {
                    const codeStr = (o.order_code || '').toLowerCase();
                    const nameStr = (o.buyer_name || '').toLowerCase();
                    const addrStr = (o.buyer_address || '').toLowerCase();
                    const statusStr = (o.status || '').toLowerCase();
                    const payStr = (o.payment_method || '').toLowerCase();
                    const courierStr = (o.expedition || '').toLowerCase();
                    const totalStr = String(o.total_price || '').toLowerCase();
                    
                    let itemsStr = '';
                    if (o.items && Array.isArray(o.items)) {
                        itemsStr = o.items.map(it => `${it.title || ''} ${it.variant || ''}`).join(' ').toLowerCase();
                    }

                    const combined = `${codeStr} ${nameStr} ${addrStr} ${statusStr} ${payStr} ${courierStr} ${totalStr} ${itemsStr}`;
                    return keywords.every(kw => combined.includes(kw));
                });
            }

            const countEl = document.getElementById('admin-order-search-count-num');
            if (countEl) countEl.innerText = `${filteredOrders.length} / ${globalOrders.length}`;

            if (filteredOrders.length === 0) {
                tbody.innerHTML = `<tr><td colspan="7" class="p-8 text-center text-gray-400">
                    <i class="fa-solid fa-clipboard-list text-3xl mb-2"></i><br>${t.admin_order_empty || 'Belum ada pesanan masuk untuk filter ini.'}
                </td></tr>`;
                return;
            }

            const labelProcess = t.step_process || "Diproses";
            const labelShipped = t.step_shipped || "Dikirim";
            const labelArrived = t.step_arrived || "Selesai";

            filteredOrders.forEach(o => {
                const tr = document.createElement('tr');
                tr.className = "hover:bg-gray-50 transition-colors";
                tr.innerHTML = `
                    <td class="p-2 border font-bold text-serprima">${o.order_code || '#SERP-1001'}</td>
                    <td class="p-2 border">
                        <div class="font-bold text-gray-800">${o.buyer_name}</div>
                        <div class="text-[10px] text-gray-500 line-clamp-1" title="${o.buyer_address}">${o.buyer_address}</div>
                        <div class="text-[9px] text-indigo-600 font-bold mt-1 bg-indigo-50 inline-block px-1.5 py-0.5 rounded">${new Date(o.created_at).toLocaleString('id-ID')}</div>
                    </td>
                    <td class="p-2 border text-[11px] text-gray-600">
                        <div class="truncate w-32" title="${o.payment_method}"><b>${t.admin_order_pay || 'Bayar:'}</b> ${o.payment_method.includes(' || PROOF:') ? o.payment_method.split(' || PROOF:')[0] : (o.payment_method || 'COD')}</div>
                        ${o.payment_method && o.payment_method.includes(' || PROOF:') ? `<button onclick="viewPaymentProof('${o.order_code}')" class="mt-1 bg-blue-100 hover:bg-blue-200 text-blue-700 px-2 py-1 rounded text-[9px] font-bold border border-blue-300 flex items-center gap-1 cursor-pointer"><i class="fa-solid fa-image"></i> ${t.admin_order_proof_btn || 'Lihat Bukti'}</button>` : ''}
                        <div class="truncate w-32 mt-1" title="${o.expedition}"><b>${t.admin_order_courier || 'Kurir:'}</b> ${o.expedition || 'Kurir Toko'}</div>
                    </td>
                    <td class="p-2 border font-black text-gray-900">${formatPrice(o.total_price)}</td>
                    <td class="p-2 border font-bold">
                        <span class="${o.status === 'Selesai' || o.status === "To'o Ona" ? 'bg-green-100 text-green-800' : (o.status === 'Dikirim' || o.status === 'Envia' ? 'bg-amber-100 text-amber-800' : 'bg-blue-100 text-blue-800')} text-[10px] px-2 py-0.5 rounded-full whitespace-nowrap">
                            ${o.status === 'Selesai' || o.status === "To'o Ona" ? labelArrived : (o.status === 'Dikirim' || o.status === 'Envia' ? labelShipped : labelProcess)}
                        </span>
                    </td>
                    <td class="p-2 border">
                        <select onchange="updateOrderStatus('${o.id || o.order_code}', this.value)" class="p-1.5 border border-gray-300 rounded-lg text-[11px] font-bold bg-white w-full focus:ring-1 focus:ring-serprima focus:outline-none">
                            <option value="Diproses" ${o.status === 'Diproses' || o.status === 'Prosesu' || o.status === 'Processing' || o.status === 'Em Processamento' ? 'selected' : ''}>${labelProcess}</option>
                            <option value="Dikirim" ${o.status === 'Dikirim' || o.status === 'Envia' || o.status === 'Shipped' || o.status === 'Enviado' ? 'selected' : ''}>${labelShipped}</option>
                            <option value="Selesai" ${o.status === 'Selesai' || o.status === "To'o Ona" || o.status === 'Arrived' || o.status === 'Entregue' ? 'selected' : ''}>${labelArrived}</option>
                        </select>
                    </td>
                    <td class="p-2 border text-center">
                        <div class="flex flex-col gap-1 items-center">
                            <div class="flex w-full gap-1">
                                <button onclick="printAdminOrder('${o.id || o.order_code}', 'a4')" class="flex-1 bg-emerald-600 hover:bg-emerald-700 text-white text-[10px] font-bold py-1.5 rounded-md shadow-sm transition flex items-center justify-center cursor-pointer" title="${t.admin_order_print_a4 || 'Cetak Nota A4 Warna'}">
                                    <i class="fa-solid fa-file-invoice"></i>
                                </button>
                                <button onclick="printAdminOrder('${o.id || o.order_code}', 'thermal')" class="flex-1 bg-gray-800 hover:bg-black text-white text-[10px] font-bold py-1.5 rounded-md shadow-sm transition flex items-center justify-center cursor-pointer" title="${t.admin_order_print_thermal || 'Cetak Struk Thermal'}">
                                    <i class="fa-solid fa-receipt"></i>
                                </button>
                            </div>
                            <button onclick="deleteAdminOrder('${o.id || o.order_code}')" class="w-full bg-red-50 hover:bg-red-100 text-red-600 border border-red-200 text-[10px] font-bold px-2 py-1.5 rounded-md transition flex items-center justify-center gap-1 cursor-pointer" title="${t.admin_order_btn_del || 'Hapus Order'}">
                                <i class="fa-solid fa-trash-can"></i> ${t.admin_order_btn_del || 'Hapus'}
                            </button>
                        </div>
                    </td>
                </tr>`;
                tbody.appendChild(tr);
            });
        }

        async function deleteAdminOrder(orderId) {
            const confirmDelete = await Swal.fire({
                title: 'Hapus Pesanan?',
                html: "Data pesanan ini akan <b>dihapus secara permanen</b> dari Database Supabase.<br>Tindakan ini tidak bisa dibatalkan.",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#e53e3e',
                cancelButtonColor: '#64748b',
                confirmButtonText: 'Ya, Hapus Data!',
                cancelButtonText: 'Batal'
            });

            if (!confirmDelete.isConfirmed) return;

            if (!isCanvasPreview && supabaseClient) {
                try {
                    const { error } = await supabaseClient.from('orders').delete().eq('id', orderId);
                    if (error) {
                        // Fallback delete by order_code if id wasn't matched (for dummy fallback safety)
                        const { error: err2 } = await supabaseClient.from('orders').delete().eq('order_code', orderId);
                        if (err2) throw err2;
                    }
                } catch(e) { 
                    console.warn("Delete order error:", e); 
                    Swal.fire({ icon: 'error', title: 'Gagal Menghapus', text: e.message });
                    return;
                }
            }

            globalOrders = globalOrders.filter(o => String(o.id) !== String(orderId) && o.order_code !== orderId);
            renderAdminOrdersTable();

            Swal.fire({ 
                icon: 'success', 
                title: 'Pesanan Dihapus', 
                text: 'Data order berhasil dihapus dari sistem.',
                toast: true, 
                position: 'bottom-end', 
                timer: 2000, 
                showConfirmButton: false 
            });
        }

        function viewPaymentProof(orderCode) {
            const order = globalOrders.find(o => o.order_code === orderCode);
            if (!order || !order.payment_method || !order.payment_method.includes(' || PROOF:')) return;

            const proofBase64 = order.payment_method.split(' || PROOF:')[1];
            
            Swal.fire({
                title: 'Bukti Pembayaran (Admin)',
                imageUrl: proofBase64,
                imageAlt: 'Foto Bukti Transfer',
                confirmButtonText: 'Tutup',
                confirmButtonColor: shopSettings.themeColor || '#e53e3e',
                customClass: {
                    image: 'rounded-lg border shadow-md max-h-[60vh] object-contain'
                }
            });
        }

        function viewTrackedPaymentProof() {
            if (!activeTrackedOrder || !activeTrackedOrder.payment_method || !activeTrackedOrder.payment_method.includes(' || PROOF:')) return;
            
            const proofBase64 = activeTrackedOrder.payment_method.split(' || PROOF:')[1];
            
            Swal.fire({
                title: 'Bukti Pembayaran Klien',
                imageUrl: proofBase64,
                imageAlt: 'Foto Bukti Transfer',
                confirmButtonText: 'Tutup / Taka',
                confirmButtonColor: shopSettings.themeColor || '#e53e3e',
                customClass: {
                    image: 'rounded-lg border shadow-md max-h-[60vh] object-contain'
                }
            });
        }

        function printSalesReport() {
            let filteredOrders = globalOrders;
            const now = new Date();
            const t = translations[currentLang] || translations['tl'];
            
            let periodText = t.admin_filter_all || "Semua Waktu";
            
            if (currentOrderFilter === 'today') {
                periodText = (t.admin_filter_today || "Hari Ini") + " (" + now.toLocaleDateString('id-ID') + ")";
                filteredOrders = globalOrders.filter(o => new Date(o.created_at).toDateString() === now.toDateString());
            } else if (currentOrderFilter === 'week') {
                periodText = t.admin_filter_week || "Minggu Ini";
                const firstDayOfWeek = new Date(now);
                firstDayOfWeek.setDate(now.getDate() - now.getDay());
                firstDayOfWeek.setHours(0,0,0,0);
                filteredOrders = globalOrders.filter(o => new Date(o.created_at) >= firstDayOfWeek);
            } else if (currentOrderFilter === 'month') {
                periodText = (t.admin_filter_month || "Bulan Ini") + " " + now.toLocaleString('id-ID', { month: 'long', year: 'numeric' });
                filteredOrders = globalOrders.filter(o => new Date(o.created_at).getMonth() === now.getMonth() && new Date(o.created_at).getFullYear() === now.getFullYear());
            } else if (currentOrderFilter === 'year') {
                periodText = (t.admin_filter_year || "Tahun Ini") + " " + now.getFullYear();
                filteredOrders = globalOrders.filter(o => new Date(o.created_at).getFullYear() === now.getFullYear());
            } else if (currentOrderFilter === 'custom') {
                const dateFromVal = document.getElementById('admin-date-from')?.value;
                const dateToVal = document.getElementById('admin-date-to')?.value;
                periodText = (t.admin_filter_custom || "Pilih Kalender") + ": " + (dateFromVal || '...') + " s/d " + (dateToVal || '...');
                filteredOrders = globalOrders.filter(o => {
                    const orderDate = new Date(o.created_at);
                    if (dateFromVal && dateToVal) {
                        return orderDate >= new Date(dateFromVal + 'T00:00:00') && orderDate <= new Date(dateToVal + 'T23:59:59');
                    } else if (dateFromVal) {
                        return orderDate >= new Date(dateFromVal + 'T00:00:00');
                    } else if (dateToVal) {
                        return orderDate <= new Date(dateToVal + 'T23:59:59');
                    }
                    return true;
                });
            }

            // JUGA TERAPKAN KATA KUNCI PENCARIAN TERAKHIR JIKA ADA
            const searchQuery = document.getElementById('admin-order-search-input')?.value.toLowerCase().trim() || '';
            if (searchQuery) {
                const keywords = searchQuery.split(/\s+/);
                filteredOrders = filteredOrders.filter(o => {
                    const codeStr = (o.order_code || '').toLowerCase();
                    const nameStr = (o.buyer_name || '').toLowerCase();
                    const addrStr = (o.buyer_address || '').toLowerCase();
                    const statusStr = (o.status || '').toLowerCase();
                    const payStr = (o.payment_method || '').toLowerCase();
                    const courierStr = (o.expedition || '').toLowerCase();
                    const totalStr = String(o.total_price || '').toLowerCase();
                    
                    let itemsStr = '';
                    if (o.items && Array.isArray(o.items)) {
                        itemsStr = o.items.map(it => `${it.title || ''} ${it.variant || ''}`).join(' ').toLowerCase();
                    }

                    const combined = `${codeStr} ${nameStr} ${addrStr} ${statusStr} ${payStr} ${courierStr} ${totalStr} ${itemsStr}`;
                    return keywords.every(kw => combined.includes(kw));
                });
            }

            if(filteredOrders.length === 0) {
                Swal.fire({ icon: 'warning', title: 'Data Kosong', text: 'Tidak ada data pesanan yang masuk dalam kriteria filter Anda saat ini.' });
                return;
            }

            let totalOmset = 0;
            let rowsHtml = '';
            filteredOrders.forEach((o, i) => {
                let safePaymentMethod = o.payment_method || 'COD';
                if (safePaymentMethod.includes(' || PROOF:')) {
                    safePaymentMethod = safePaymentMethod.split(' || PROOF:')[0];
                }

                totalOmset += parseFloat(o.total_price) || 0;
                rowsHtml += `
                    <tr>
                        <td style="padding: 8px; border-bottom: 1px solid #ddd; text-align: center;">${i+1}</td>
                        <td style="padding: 8px; border-bottom: 1px solid #ddd;">${new Date(o.created_at).toLocaleDateString('id-ID')}</td>
                        <td style="padding: 8px; border-bottom: 1px solid #ddd; font-weight: bold; color: #1e293b;">${o.order_code}</td>
                        <td style="padding: 8px; border-bottom: 1px solid #ddd;">
                            ${o.buyer_name}<br>
                            <span style="font-size:10px; color:#64748b;">${safePaymentMethod}</span>
                        </td>
                        <td style="padding: 8px; border-bottom: 1px solid #ddd;">
                            <span style="font-size:10px; font-weight:bold; padding: 2px 6px; border-radius: 4px; background: #f1f5f9;">${o.status}</span>
                        </td>
                        <td style="padding: 8px; border-bottom: 1px solid #ddd; text-align: right; font-weight: bold;">${formatPrice(o.total_price)}</td>
                    </tr>
                `;
            });

            const htmlContent = `
            <!DOCTYPE html>
            <html>
            <head>
                <meta charset="utf-8">
                <title>${t.report_title || 'Laporan Penjualan'}</title>
                <style>
                    @page { margin: 0; } /* Ini berfungsi untuk menghilangkan header/footer bawaan browser (Tanggal, about:blank, Hal 1/1) */
                    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; padding: 20px; margin: 15mm; color: #333; }
                    .header { text-align: center; margin-bottom: 30px; border-bottom: 2px solid ${shopSettings.themeColor || '#e53e3e'}; padding-bottom: 15px; }
                    .title { font-size: 24px; font-weight: 900; color: ${shopSettings.themeColor || '#e53e3e'}; margin: 0; text-transform: uppercase; }
                    .subtitle { font-size: 14px; color: #666; margin-top: 5px; }
                    table { width: 100%; border-collapse: collapse; margin-bottom: 20px; font-size: 12px; }
                    th { background-color: #f8fafc; padding: 10px; text-align: left; border-bottom: 2px solid #ccc; text-transform: uppercase; font-size: 11px; color: #475569; }
                    .summary { background-color: #fef2f2; padding: 15px; border-radius: 8px; border: 1px solid #fca5a5; text-align: right; }
                    .summary-text { font-size: 20px; font-weight: 900; color: #b91c1c; }
                    
                    @media print {
                        body { padding: 0; margin: 15mm; }
                    }
                </style>
            </head>
            <body>
                <div class="header">
                    ${shopSettings.brandLogoUrl ? `<img src="${shopSettings.brandLogoUrl}" style="max-height: 70px; max-width: 250px; margin-bottom: 12px; object-fit: contain;">` : ''}
                    <h1 class="title">${(shopSettings.brandName || 'SERPRIMA ONLINE SHOP').toUpperCase()} - ${t.report_title || 'LAPORAN PENJUALAN'}</h1>
                    <div class="subtitle">${t.report_period || 'Periode Laporan:'} <b>${periodText}</b> &nbsp;|&nbsp; ${t.report_printed || 'Dicetak:'} ${new Date().toLocaleString('id-ID')}</div>
                </div>
                <table>
                    <thead>
                        <tr>
                            <th style="text-align: center;">${t.report_col_no || 'No'}</th>
                            <th>${t.report_col_date || 'Tanggal'}</th>
                            <th>${t.report_col_code || 'Kode Order'}</th>
                            <th>${t.report_col_customer || 'Pelanggan & Info'}</th>
                            <th>${t.report_col_status || 'Status'}</th>
                            <th style="text-align: right;">${t.report_col_total || 'Total Pembelian'}</th>
                        </tr>
                    </thead>
                    <tbody>
                        ${rowsHtml}
                    </tbody>
                </table>
                <div class="summary">
                    ${t.report_summary_count || 'Total Pesanan Laporan Ini:'} <b>${filteredOrders.length} ${t.report_summary_transaction || 'Transaksi'}</b><br>
                    <span class="summary-text">${t.report_summary_gross || 'TOTAL OMSET KOTOR:'} ${formatPrice(totalOmset)}</span>
                </div>
                <div style="margin-top: 40px; text-align: center; font-size: 11px; color: #94a3b8;">
                    ${t.report_footer_auto || 'Dicetak secara otomatis dari Sistem'}<br>
                    ${shopSettings.copyrightText || '@Serprima Unipessoal, Lda'}<br>
                    ${shopSettings.systemCraftedText || 'System Crafted by DigitalNetCare @copyright'}
                </div>
            </body>
            </html>
            `;

            executePrint(htmlContent);
        }

        async function updateOrderStatus(orderId, newStatus) {
            if (!isCanvasPreview && supabaseClient) {
                try {
                    await supabaseClient.from('orders').update({ status: newStatus }).eq('id', orderId);
                } catch(e) { console.warn("Status update notice:", e); }
            }
            const order = globalOrders.find(o => String(o.id) === String(orderId) || o.order_code === orderId);
            if (order) order.status = newStatus;

            Swal.fire({ icon: 'success', title: 'Status Diperbarui!', text: `Status pesanan diubah ke: ${newStatus}`, toast: true, position: 'bottom-end', timer: 2000, showConfirmButton: false });
        }

        function renderAdminPaymentMethods() {
            const container = document.getElementById('admin-payment-methods-list');
            if (!container) return;
            container.innerHTML = '';

            const t = translations[currentLang] || translations['tl'];
            const methodNumLbl = t.admin_social_pay_method_num || 'Metode Pembayaran #';
            const delBtn = t.admin_btn_delete || 'Hapus';
            const nameLbl = t.admin_social_pay_name_lbl || 'Nama Bank / Metode';
            const namePh = t.admin_social_pay_name_ph || 'Contoh: 🏦 Bank BNCTL / Mandiri / MOSAN';
            const qrLbl = t.admin_social_pay_qr_lbl || 'Link Foto QR Code Scan';
            const uploadBtn = t.admin_btn_upload || 'Upload Foto';
            const qrPh = t.admin_social_pay_qr_ph || 'https://... (Paste URL Foto QR)';
            const previewLbl = t.admin_social_pay_qr_preview || 'Preview QR Scan:';
            const emptyLbl = t.admin_social_pay_qr_empty || 'Belum ada QR Code (Sistem tidak akan meminta bukti transfer jika QR kosong)';

            adminPaymentMethods.forEach((item, index) => {
                const nameVal = (typeof item === 'object' && item !== null) ? (item.name || '') : String(item);
                const qrVal = (typeof item === 'object' && item !== null) ? (item.qrCode || '') : '';

                const div = document.createElement('div');
                div.className = "bg-white p-3 border rounded-xl space-y-2 shadow-sm";
                div.innerHTML = `
                    <div class="flex items-center justify-between gap-2 border-b pb-1.5">
                        <span class="text-[11px] font-bold text-gray-700">${methodNumLbl}${index + 1}</span>
                        <button type="button" onclick="removeAdminPaymentMethodRow(${index})" class="text-red-500 hover:text-red-700 text-xs font-bold p-1 cursor-pointer" title="${delBtn}">
                            <i class="fa-solid fa-trash mr-1"></i> ${delBtn}
                        </button>
                    </div>
                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-2 text-xs">
                        <div>
                            <label class="block text-[10px] font-bold text-gray-600 mb-0.5">${nameLbl}</label>
                            <input type="text" value="${nameVal}" oninput="updateAdminPaymentMethodData(${index}, 'name', this.value)" 
                                placeholder="${namePh}" 
                                class="w-full p-2 border rounded-lg font-semibold">
                        </div>
                        <div>
                            <div class="flex justify-between items-center mb-0.5">
                                <label class="block text-[10px] font-bold text-gray-600">${qrLbl}</label>
                                <label class="text-blue-600 font-bold hover:underline cursor-pointer text-[10px]">
                                    <i class="fa-solid fa-upload mr-0.5"></i> ${uploadBtn}
                                    <input type="file" accept="image/*" onchange="handleAdminQrFileUpload(event, ${index})" class="hidden">
                                </label>
                            </div>
                            <input type="text" value="${qrVal.startsWith('data:') ? '[Foto QR Di-upload]' : qrVal}" 
                                oninput="updateAdminPaymentMethodData(${index}, 'qrCode', this.value)" 
                                placeholder="${qrPh}" 
                                class="w-full p-2 border rounded-lg font-medium text-xs">
                        </div>
                    </div>
                    ${qrVal ? `
                        <div class="pt-1 flex items-center gap-2 bg-amber-50 p-2 rounded-lg border border-amber-200">
                            <span class="text-[10px] text-amber-900 font-bold">${previewLbl}</span>
                            <img src="${qrVal}" onerror="this.onerror=null; this.src='';" class="w-12 h-12 object-contain bg-white border p-0.5 rounded shadow-sm">
                        </div>
                    ` : `<span class="block text-[10px] text-gray-400 italic">${emptyLbl}</span>`}
                `;
                container.appendChild(div);
            });
        }

        function addAdminPaymentMethodRow() {
            adminPaymentMethods.push({ name: '', qrCode: '' });
            renderAdminPaymentMethods();
        }

        function removeAdminPaymentMethodRow(index) {
            if (adminPaymentMethods.length <= 1) {
                adminPaymentMethods = [{ name: '', qrCode: '' }];
            } else {
                adminPaymentMethods.splice(index, 1);
            }
            renderAdminPaymentMethods();
        }

        function updateAdminPaymentMethodData(index, field, value) {
            if (typeof adminPaymentMethods[index] !== 'object' || adminPaymentMethods[index] === null) {
                adminPaymentMethods[index] = { name: String(adminPaymentMethods[index]), qrCode: '' };
            }
            adminPaymentMethods[index][field] = value;
            if (field === 'qrCode') {
                renderAdminPaymentMethods();
            }
        }

        async function handleAdminQrFileUpload(event, index) {
            const file = event.target.files[0];
            if (!file) return;

            Swal.fire({ title: 'Memproses QR Code...', allowOutsideClick: false, didOpen: () => { Swal.showLoading(); } });

            try {
                // QR Code menggunakan setting medium
                const dataUrl = await compressUploadedImage(file, 'medium');
                updateAdminPaymentMethodData(index, 'qrCode', dataUrl);
                renderAdminPaymentMethods();
            } catch (e) {
                console.error("QR compression error:", e);
                Swal.fire({ icon: 'error', title: 'Gagal', text: 'Gagal memproses gambar QR Code.' });
            }
            Swal.close();
        }

        function renderAdminExpeditions() {
            const container = document.getElementById('admin-expeditions-list');
            if (!container) return;
            container.innerHTML = '';
            
            const t = translations[currentLang] || translations['tl'];
            const expPh = t.admin_social_exp_ph || 'Contoh: 🛵 Kurir Toko (Area Dili)';
            const delBtn = t.admin_btn_delete || 'Hapus';

            adminExpeditions.forEach((val, index) => {
                const div = document.createElement('div');
                div.className = "flex items-center gap-2 bg-white p-2 border rounded-lg shadow-sm";
                div.innerHTML = `
                    <span class="text-[11px] font-bold text-gray-500 w-6 text-center">${index + 1}</span>
                    <input type="text" value="${val}" oninput="updateAdminExpeditionData(${index}, this.value)" 
                        placeholder="${expPh}" 
                        class="flex-1 p-2 border rounded-md text-xs font-semibold">
                    <button type="button" onclick="removeAdminExpeditionRow(${index})" class="text-red-500 hover:text-red-700 text-xs font-bold p-1 cursor-pointer" title="${delBtn}">
                        <i class="fa-solid fa-trash"></i>
                    </button>
                `;
                container.appendChild(div);
            });
        }

        function addAdminExpeditionRow() {
            adminExpeditions.push('');
            renderAdminExpeditions();
        }

        function removeAdminExpeditionRow(index) {
            if (adminExpeditions.length <= 1) {
                adminExpeditions = [''];
            } else {
                adminExpeditions.splice(index, 1);
            }
            renderAdminExpeditions();
        }

        function updateAdminExpeditionData(index, value) {
            adminExpeditions[index] = value;
        }

        // --- MANAJEMEN KATEGORI DINAMIS (ADMIN) ---
        function renderAdminCategories() {
            const container = document.getElementById('admin-categories-list');
            if (!container) return;
            container.innerHTML = '';
            
            adminCategories.forEach((cat, index) => {
                const div = document.createElement('div');
                div.className = "flex items-center gap-2 bg-white p-2 border rounded-lg shadow-sm";
                div.innerHTML = `
                    <span class="text-[11px] font-bold text-gray-500 w-6 text-center">${index + 1}</span>
                    <input type="text" value="${cat}" oninput="updateAdminCategoryData(${index}, this.value)" 
                        placeholder="Nama Kategori (Maks. 20 huruf)" 
                        class="flex-1 p-2 border rounded-md text-xs font-semibold focus:ring-1 focus:ring-serprima focus:outline-none">
                    <div class="flex items-center gap-1">
                        <button type="button" onclick="moveAdminCategoryUp(${index})" class="text-blue-500 hover:text-blue-700 text-xs font-bold p-1.5 cursor-pointer bg-blue-50 rounded" title="Geser ke Atas">
                            <i class="fa-solid fa-arrow-up"></i>
                        </button>
                        <button type="button" onclick="moveAdminCategoryDown(${index})" class="text-blue-500 hover:text-blue-700 text-xs font-bold p-1.5 cursor-pointer bg-blue-50 rounded" title="Geser ke Bawah">
                            <i class="fa-solid fa-arrow-down"></i>
                        </button>
                        <button type="button" onclick="removeAdminCategoryRow(${index})" class="text-red-500 hover:text-red-700 text-xs font-bold p-1.5 cursor-pointer ml-1" title="Hapus">
                            <i class="fa-solid fa-trash"></i>
                        </button>
                    </div>
                `;
                container.appendChild(div);
            });
        }

        function addAdminCategoryRow() {
            adminCategories.push('Kategori Baru');
            renderAdminCategories();
        }

        function removeAdminCategoryRow(index) {
            if (adminCategories.length <= 1) {
                Swal.fire({ icon: 'warning', title: 'Perhatian', text: 'Minimal harus ada 1 kategori!' });
                return;
            }
            adminCategories.splice(index, 1);
            renderAdminCategories();
        }

        function moveAdminCategoryUp(index) {
            if (index > 0) {
                const temp = adminCategories[index];
                adminCategories[index] = adminCategories[index - 1];
                adminCategories[index - 1] = temp;
                renderAdminCategories();
            }
        }

        function moveAdminCategoryDown(index) {
            if (index < adminCategories.length - 1) {
                const temp = adminCategories[index];
                adminCategories[index] = adminCategories[index + 1];
                adminCategories[index + 1] = temp;
                renderAdminCategories();
            }
        }

        function updateAdminCategoryData(index, value) {
            adminCategories[index] = value;
        }

        function openAddProductForm() {
            cancelEditProduct();
            const formCard = document.getElementById('admin-product-form-card');
            if (formCard) {
                formCard.classList.remove('hidden');
                formCard.scrollIntoView({ behavior: 'smooth' });
            }
        }

        function addAdminMainImageRow(url = '') {
            adminMainImages.push(url);
            renderAdminMainImages();
        }

        function removeAdminMainImageRow(index) {
            if (adminMainImages.length <= 1) {
                adminMainImages = [''];
            } else {
                adminMainImages.splice(index, 1);
            }
            renderAdminMainImages();
        }

        function updateAdminMainImageData(index, value) {
            adminMainImages[index] = value;
        }

        async function handleMultipleMainFileUpload(event) {
            const files = event.target.files;
            if (!files || files.length === 0) return;

            const qualitySetting = shopSettings.imageCompression || 'medium';

            Swal.fire({ title: 'Memproses Gambar...', text: 'Mengkompresi foto produk sesuai pengaturan sistem...', allowOutsideClick: false, didOpen: () => { Swal.showLoading(); } });

            for (let i = 0; i < files.length; i++) {
                try {
                    const dataUrl = await compressUploadedImage(files[i], qualitySetting);
                    if (adminMainImages.length === 1 && adminMainImages[0] === '') {
                        adminMainImages[0] = dataUrl;
                    } else {
                        adminMainImages.push(dataUrl);
                    }
                } catch (e) {
                    console.error("Main Image compression error:", e);
                }
            }
            
            Swal.close();
            renderAdminMainImages();
        }

        function renderAdminMainImages() {
            const container = document.getElementById('admin-main-images-list');
            if (!container) return;
            container.innerHTML = '';

            adminMainImages.forEach((url, idx) => {
                const div = document.createElement('div');
                div.className = "flex items-center gap-2 bg-white p-2 border rounded-lg shadow-sm";
                div.innerHTML = `
                    <span class="text-[11px] font-bold text-gray-500 w-12">Foto #${idx + 1}</span>
                    <input type="text" placeholder="https://... (URL Gambar)" 
                        value="${url.startsWith('data:') ? '[File Di-upload]' : url}" 
                        oninput="updateAdminMainImageData(${idx}, this.value)" 
                        class="flex-1 p-1.5 border rounded-md text-xs">
                    ${url ? `<img src="${url}" onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';" class="w-8 h-8 object-contain bg-slate-100 rounded border">` : ''}
                    <button type="button" onclick="removeAdminMainImageRow(${idx})" class="text-red-500 hover:text-red-700 text-xs font-bold p-1 cursor-pointer">
                        <i class="fa-solid fa-trash"></i>
                    </button>
                `;
                container.appendChild(div);
            });
        }

        function renderAdminBannerImages() {
            const container = document.getElementById('admin-banner-images-list');
            if (!container) return;
            container.innerHTML = '';

            if (adminBannerImages.length === 0) {
                adminBannerImages = [...bannerData.images];
            }

            adminBannerImages.forEach((url, idx) => {
                const div = document.createElement('div');
                div.className = "flex items-center gap-2 bg-white p-2 border rounded-lg shadow-sm";
                div.innerHTML = `
                    <span class="text-[11px] font-bold text-gray-500 w-14">Slide #${idx + 1}</span>
                    <input type="text" placeholder="https://... (URL Foto Banner)" 
                        value="${url.startsWith('data:') ? '[File Di-upload]' : url}" 
                        oninput="updateAdminBannerImageData(${idx}, this.value)" 
                        onchange="updateAdminBannerImageData(${idx}, this.value)" 
                        onpaste="setTimeout(() => updateAdminBannerImageData(${idx}, this.value), 50)" 
                        class="flex-1 p-1.5 border rounded-md text-xs font-medium focus:ring-1 focus:ring-serprima">
                    <img id="banner-preview-img-${idx}" src="${url}" 
                        onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';" 
                        class="w-12 h-8 object-cover bg-slate-100 rounded border ${url ? '' : 'hidden'}">
                    <button type="button" onclick="removeAdminBannerImageRow(${idx})" class="text-red-500 hover:text-red-700 text-xs font-bold p-1.5 cursor-pointer">
                        <i class="fa-solid fa-trash"></i>
                    </button>
                `;
                container.appendChild(div);
            });
        }

        function updateAdminBannerImageData(index, value) {
            adminBannerImages[index] = value;
            const imgPreview = document.getElementById(`banner-preview-img-${index}`);
            if (imgPreview) {
                if (value && value.trim() !== '') {
                    imgPreview.src = value;
                    imgPreview.classList.remove('hidden');
                } else {
                    imgPreview.src = '';
                    imgPreview.classList.add('hidden');
                }
            }
        }

        function removeAdminBannerImageRow(index) {
            if (adminBannerImages.length <= 1) {
                adminBannerImages = [''];
            } else {
                adminBannerImages.splice(index, 1);
            }
            renderAdminBannerImages();
        }

        function addAdminBannerImageRow(url = '') {
            adminBannerImages.push(url);
            renderAdminBannerImages();
        }

        async function handleMultipleBannerFileUpload(event) {
            const files = event.target.files;
            if (!files || files.length === 0) return;

            // Banner direkomendasikan minimal kualitas Medium agar tidak terlalu pecah di tampilan besar
            const setting = shopSettings.imageCompression || 'medium';
            const qualitySetting = setting === 'low' ? 'medium' : setting; 

            Swal.fire({ title: 'Memproses Gambar...', text: 'Mengkompresi foto banner...', allowOutsideClick: false, didOpen: () => { Swal.showLoading(); } });

            for (let i = 0; i < files.length; i++) {
                try {
                    const dataUrl = await compressUploadedImage(files[i], qualitySetting);
                    if (adminBannerImages.length === 1 && adminBannerImages[0] === '') {
                        adminBannerImages[0] = dataUrl;
                    } else {
                        adminBannerImages.push(dataUrl);
                    }
                } catch (e) {
                    console.error("Banner compression error:", e);
                }
            }
            
            Swal.close();
            renderAdminBannerImages();
        }

        function addAdminVariantRow(initialName = '', initialImages = [], initialPrice = '') {
            const id = Date.now() + Math.random().toString(36).substring(2, 5);
            const imgs = Array.isArray(initialImages) && initialImages.length > 0 ? initialImages : [''];
            adminVariantRows.push({ id, name: initialName, images: imgs, price: initialPrice });
            renderAdminVariantRows();
        }

        function addAdminVariantImage(variantId, url = '') {
            const row = adminVariantRows.find(r => r.id === variantId);
            if (row) {
                if (!row.images) row.images = [];
                row.images.push(url);
                renderAdminVariantRows();
            }
        }

        async function handleMultipleVariantFileUpload(event, variantId) {
            const files = event.target.files;
            if (!files || files.length === 0) return;

            const row = adminVariantRows.find(r => r.id === variantId);
            if (!row) return;

            if (!row.images) row.images = [];
            const qualitySetting = shopSettings.imageCompression || 'medium';

            Swal.fire({ title: 'Memproses Gambar...', text: 'Mengkompresi foto varian...', allowOutsideClick: false, didOpen: () => { Swal.showLoading(); } });

            for (let i = 0; i < files.length; i++) {
                try {
                    const dataUrl = await compressUploadedImage(files[i], qualitySetting);
                    if (row.images.length === 1 && row.images[0] === '') {
                        row.images[0] = dataUrl;
                    } else {
                        row.images.push(dataUrl);
                    }
                } catch (e) {
                    console.error("Variant compression error:", e);
                }
            }
            
            Swal.close();
            renderAdminVariantRows();
        }

        function removeAdminVariantRow(id) {
            adminVariantRows = adminVariantRows.filter(r => r.id !== id);
            renderAdminVariantRows();
        }

        function updateAdminVariantData(id, field, value) {
            const row = adminVariantRows.find(r => r.id === id);
            if (row) {
                row[field] = value;
            }
        }

        function updateAdminVariantImageData(variantId, imgIdx, value) {
            const row = adminVariantRows.find(r => r.id === variantId);
            if (row) {
                if (!row.images) row.images = [];
                row.images[imgIdx] = value;
            }
        }

        function removeAdminVariantImage(variantId, imgIdx) {
            const row = adminVariantRows.find(r => r.id === variantId);
            if (row && row.images) {
                if (row.images.length <= 1) {
                    row.images = [''];
                } else {
                    row.images.splice(imgIdx, 1);
                }
                renderAdminVariantRows();
            }
        }

        function renderAdminVariantRows() {
            const container = document.getElementById('admin-variants-container');
            if (!container) return;
            container.innerHTML = '';

            if (adminVariantRows.length === 0) {
                container.innerHTML = `
                    <div class="text-center py-3 text-gray-400 text-xs italic bg-white border border-dashed rounded-lg">
                        Belum ada sub-varian. Klik "+ Tambah Varian" untuk membuat pilihan varian dengan foto/harga khusus.
                    </div>
                `;
                return;
            }

            adminVariantRows.forEach((row, index) => {
                const div = document.createElement('div');
                div.className = "bg-white p-2.5 rounded-lg border space-y-2 relative shadow-sm";
                
                let imgsHtml = '';
                (row.images || ['']).forEach((imgUrl, imgIdx) => {
                    imgsHtml += `
                        <div class="flex items-center gap-2">
                            <input type="text" placeholder="https://... (URL Foto Varian #${imgIdx + 1})" 
                                value="${imgUrl.startsWith('data:') ? '[File Di-upload]' : imgUrl}" 
                                oninput="updateAdminVariantImageData('${row.id}', ${imgIdx}, this.value)"
                                class="flex-1 p-1.5 border rounded-md text-xs focus:ring-1 focus:ring-serprima">
                            ${imgUrl ? `
                                <img src="${imgUrl}" onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';" class="w-8 h-8 object-cover rounded border flex-shrink-0">
                            ` : ''}
                            <button type="button" onclick="removeAdminVariantImage('${row.id}', ${imgIdx})" class="text-red-500 hover:bg-red-50 hover:text-red-700 w-7 h-7 rounded-lg flex items-center justify-center transition cursor-pointer" title="Hapus Foto Varian">
                                <i class="fa-solid fa-xmark text-sm"></i>
                            </button>
                        </div>
                    `;
                });

                div.innerHTML = `
                    <div class="flex items-center justify-between gap-2 border-b pb-1">
                        <span class="font-bold text-gray-700 text-[11px]">Varian #${index + 1}</span>
                        <button type="button" onclick="removeAdminVariantRow('${row.id}')" class="text-red-500 hover:text-red-700 text-xs font-bold cursor-pointer">
                            <i class="fa-solid fa-trash"></i> Hapus Varian
                        </button>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-2 text-xs">
                        <div>
                            <label class="block text-[10px] text-gray-500 mb-0.5">Nama Varian</label>
                            <input type="text" placeholder="Merah / RAM 8GB" 
                                value="${row.name}" 
                                oninput="updateAdminVariantData('${row.id}', 'name', this.value)"
                                class="w-full p-2 border rounded-md font-semibold">
                        </div>
                        <div>
                            <label class="block text-[10px] text-gray-500 mb-0.5">Harga Jual Varian (Opsional)</label>
                            <input type="number" placeholder="Kosongkan = Harga Dasar" 
                                value="${row.price || ''}" 
                                oninput="updateAdminVariantData('${row.id}', 'price', this.value)"
                                class="w-full p-2 border rounded-md">
                        </div>
                        <div>
                            <label class="block text-[10px] text-gray-500 mb-0.5">Harga Coret Varian (Diskon)</label>
                            <input type="number" placeholder="Cth: 250 (Kosongkan jika tak ada)" 
                                value="${row.origPrice || ''}" 
                                oninput="updateAdminVariantData('${row.id}', 'origPrice', this.value)"
                                class="w-full p-2 border rounded-md bg-red-50">
                        </div>
                    </div>

                    <div class="bg-gray-50 p-2 rounded-lg border space-y-2">
                        <div class="flex justify-between items-center text-[11px]">
                            <span class="font-bold text-gray-700">Foto-foto Varian (Bisa Banyak)</span>
                            <div class="flex items-center gap-1">
                                <button type="button" onclick="addAdminVariantImage('${row.id}')" class="text-blue-600 font-bold hover:underline cursor-pointer">
                                    + URL Foto
                                </button>
                                <span>|</span>
                                <label class="text-blue-600 font-bold hover:underline cursor-pointer">
                                    Upload Foto
                                    <input type="file" accept="image/*" multiple onchange="handleMultipleVariantFileUpload(event, '${row.id}')" class="hidden">
                                </label>
                            </div>
                        </div>
                        <div class="space-y-1.5">
                            ${imgsHtml}
                        </div>
                    </div>
                `;
                container.appendChild(div);
            });
        }

        function renderAdminProductList() {
            const tbody = document.getElementById('admin-product-list-body');
            if (!tbody) return;
            tbody.innerHTML = '';

            const t = translations[currentLang] || translations['tl'];
            const btnEdit = t.admin_prod_btn_edit || 'Edit';
            const btnDel = t.admin_prod_btn_del || 'Hapus';

            globalProducts.forEach((p, index) => {
                const tr = document.createElement('tr');
                const pImg = (p.images && p.images.length > 0 && p.images[0]) ? p.images[0] : (p.image || "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80");
                const vText = (p.variantsData && p.variantsData.length > 0) 
                    ? p.variantsData.map(v => v.price && parseFloat(v.price) > 0 ? `${v.name} (${formatPrice(parseFloat(v.price))})` : v.name).join(', ') 
                    : (p.variants || '-');

                tr.innerHTML = `
                    <td class="p-2 border font-bold text-center text-gray-500 text-xs">${index + 1}</td>
                    <td class="p-2 border">
                        <img src="${pImg}" 
                            onerror="this.onerror=null; this.src='https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80';"
                            class="w-10 h-10 object-contain rounded bg-slate-100 border">
                    </td>
                    <td class="p-2 border font-bold">${p.title}</td>
                    <td class="p-2 border font-bold text-serprima">${formatPrice(p.price)}</td>
                    <td class="p-2 border font-medium text-gray-400 line-through">${p.original_price > p.price ? formatPrice(p.original_price) : '-'}</td>
                    <td class="p-2 border text-[10px] max-w-xs truncate">${vText}</td>
                    <td class="p-2 border whitespace-nowrap">
                        <div class="flex items-center gap-1">
                            <button onclick="moveProductUp(${index})" ${index === 0 ? 'disabled class="opacity-30 cursor-not-allowed text-gray-400 p-1"' : 'class="text-blue-600 hover:bg-blue-50 p-1 rounded font-bold cursor-pointer"'} title="Up">
                                <i class="fa-solid fa-arrow-up"></i>
                            </button>
                            <button onclick="moveProductDown(${index})" ${index === globalProducts.length - 1 ? 'disabled class="opacity-30 cursor-not-allowed text-gray-400 p-1"' : 'class="text-blue-600 hover:bg-blue-50 p-1 rounded font-bold cursor-pointer"'} title="Down">
                                <i class="fa-solid fa-arrow-down"></i>
                            </button>
                            <button onclick="editProduct('${p.id}')" class="text-amber-600 hover:text-amber-800 hover:bg-amber-50 px-2 py-1 rounded font-bold text-xs flex items-center gap-1 ml-1 cursor-pointer" title="${btnEdit}">
                                <i class="fa-solid fa-pen-to-square"></i> ${btnEdit}
                            </button>
                            <button onclick="deleteProduct('${p.id}')" class="text-red-600 hover:text-red-800 hover:bg-red-50 px-2 py-1 rounded font-bold text-xs flex items-center gap-1 cursor-pointer" title="${btnDel}">
                                <i class="fa-solid fa-trash"></i> ${btnDel}
                            </button>
                        </div>
                    </td>
                `;
                tbody.appendChild(tr);
            });

            // Jalankan filter pencarian ulang agar indikator jumlah & filter tetap terjaga setelah render
            filterAdminProducts();
        }

        function clearAdminProductSearch() {
            const input = document.getElementById('admin-product-search-input');
            if (input) {
                input.value = '';
                filterAdminProducts();
            }
        }

        function filterAdminProducts() {
            const query = document.getElementById('admin-product-search-input')?.value.toLowerCase().trim() || '';
            const clearBtn = document.getElementById('admin-search-clear-btn');
            const tbody = document.getElementById('admin-product-list-body');
            if (!tbody) return;

            if (clearBtn) {
                if (query.length > 0) clearBtn.classList.remove('hidden');
                else clearBtn.classList.add('hidden');
            }

            const rows = tbody.getElementsByTagName('tr');
            let matchedCount = 0;

            if (!query) {
                for (let i = 0; i < rows.length; i++) {
                    rows[i].style.display = '';
                }
                matchedCount = globalProducts.length;
            } else {
                const keywords = query.split(/\s+/);

                for (let i = 0; i < globalProducts.length; i++) {
                    const p = globalProducts[i];
                    const row = rows[i];
                    if (!row) continue;

                    const idStr = String(p.id).toLowerCase();
                    const titleStr = (p.title || '').toLowerCase();
                    const catStr = (p.category || '').toLowerCase();
                    const locCatStr = (getLocalizedCategoryName(p.category) || '').toLowerCase();
                    const badgeStr = (p.custom_badge || '').toLowerCase();
                    const priceStr = String(p.price || '').toLowerCase();
                    const formattedPriceStr = formatPrice(p.price || 0).toLowerCase();
                    
                    let variantsStr = '';
                    if (p.variantsData && Array.isArray(p.variantsData)) {
                        variantsStr = p.variantsData.map(v => `${v.name || ''} ${v.price || ''}`).join(' ').toLowerCase();
                    } else if (p.variants) {
                        variantsStr = String(p.variants).toLowerCase();
                    }

                    let stockStatusStr = p.stock === 0 ? 'habis out of stock stok mamuk' : 'ada ready in stock';

                    const combinedText = `${idStr} ${titleStr} ${catStr} ${locCatStr} ${badgeStr} ${priceStr} ${formattedPriceStr} ${variantsStr} ${stockStatusStr}`;

                    const isMatch = keywords.every(kw => combinedText.includes(kw));

                    if (isMatch) {
                        row.style.display = '';
                        matchedCount++;
                    } else {
                        row.style.display = 'none';
                    }
                }
            }

            const countEl = document.getElementById('admin-search-count-num');
            if (countEl) countEl.innerText = `${matchedCount} / ${globalProducts.length}`;
        }

        function moveProductUp(index) {
            if (index <= 0 || index >= globalProducts.length) return;
            const temp = globalProducts[index];
            globalProducts[index] = globalProducts[index - 1];
            globalProducts[index - 1] = temp;
            renderProducts();
            renderAdminProductList();
        }

        function moveProductDown(index) {
            if (index < 0 || index >= globalProducts.length - 1) return;
            const temp = globalProducts[index];
            globalProducts[index] = globalProducts[index + 1];
            globalProducts[index + 1] = temp;
            renderProducts();
            renderAdminProductList();
        }

        function editProduct(id) {
            const product = globalProducts.find(p => String(p.id) === String(id));
            if (!product) return;

            const t = translations[currentLang] || translations['tl'];

            editingProductId = product.id;
            document.getElementById('admin-form-title').innerText = (t.admin_form_title_edit || 'Edit Produk') + ': ' + product.title;
            document.getElementById('admin-p-title').value = product.title;
            document.getElementById('admin-p-price').value = product.price;
            document.getElementById('admin-p-original-price').value = product.original_price || '';
            
            document.getElementById('admin-p-badge').value = product.custom_badge || '';
            document.getElementById('admin-p-stock').value = product.stock !== null && product.stock !== undefined ? product.stock : '';
            document.getElementById('admin-p-rating').value = product.rating || '';
            document.getElementById('admin-p-sold').value = product.sold || '';
            
            // Re-render kategori sebelum set value untuk memastikan opsi tersedia
            renderAdminCategoryDropdown();
            document.getElementById('admin-p-category').value = product.category || (shopSettings.categories && shopSettings.categories.length > 0 ? shopSettings.categories[0] : 'Elektrónika');
            
            document.getElementById('admin-p-desc').value = product.description || '';

            adminMainImages = (product.images && product.images.length > 0) ? [...product.images] : [product.image || ''];
            renderAdminMainImages();

            adminVariantRows = [];
            if (product.variantsData && product.variantsData.length > 0) {
                product.variantsData.forEach(v => {
                    adminVariantRows.push({
                        id: Date.now() + Math.random().toString(36).substring(2, 5),
                        name: v.name,
                        images: (v.images && v.images.length > 0) ? [...v.images] : [v.image || ''],
                        price: v.price || ''
                    });
                });
            } else if (product.variants) {
                product.variants.split(',').forEach(v => {
                    if (v.trim()) {
                        adminVariantRows.push({
                            id: Date.now() + Math.random().toString(36).substring(2, 5),
                            name: v.trim(),
                            images: [''],
                            price: ''
                        });
                    }
                });
            }
            renderAdminVariantRows();

            const saveBtnSpan = document.getElementById('admin-save-p-btn').querySelector('span');
            if (saveBtnSpan) {
                saveBtnSpan.innerText = t.admin_p_update_btn || 'Update Produk';
            }
            
            const formCard = document.getElementById('admin-product-form-card');
            if (formCard) {
                formCard.classList.remove('hidden');
                formCard.scrollIntoView({ behavior: 'smooth' });
            }
        }

        function cancelEditProduct() {
            editingProductId = null;
            const t = translations[currentLang] || translations['tl'];

            document.getElementById('admin-form-title').innerText = t.admin_form_title_add || 'Tambah / Post Produk Baru';
            document.getElementById('admin-p-title').value = '';
            document.getElementById('admin-p-price').value = '';
            document.getElementById('admin-p-original-price').value = '';
            
            document.getElementById('admin-p-badge').value = '';
            document.getElementById('admin-p-stock').value = '';
            document.getElementById('admin-p-rating').value = '';
            document.getElementById('admin-p-sold').value = '';
            
            document.getElementById('admin-p-desc').value = '';
            adminMainImages = [''];
            renderAdminMainImages();
            adminVariantRows = [];
            renderAdminVariantRows();

            const saveBtnSpan = document.getElementById('admin-save-p-btn').querySelector('span');
            if (saveBtnSpan) {
                saveBtnSpan.innerText = t.admin_p_save_btn || 'Simpan Produk';
            }
            
            const formCard = document.getElementById('admin-product-form-card');
            if (formCard) {
                formCard.classList.add('hidden');
            }
        }

        async function saveNewProduct() {
            const title = document.getElementById('admin-p-title').value.trim();
            const price = parseFloat(document.getElementById('admin-p-price').value);
            const origPrice = parseFloat(document.getElementById('admin-p-original-price').value) || 0;
            const category = document.getElementById('admin-p-category').value;
            let desc = document.getElementById('admin-p-desc').value.trim();
            
            const customBadge = document.getElementById('admin-p-badge').value.trim();
            const stockInput = document.getElementById('admin-p-stock').value.trim();
            const ratingVal = parseFloat(document.getElementById('admin-p-rating').value) || 5.0;
            const soldVal = parseInt(document.getElementById('admin-p-sold').value) || 0;

            if (!title || isNaN(price)) {
                Swal.fire({ icon: 'warning', title: 'Data Inkompletu', text: 'Isi Nama dan Harga Jual Aktual Produk!' });
                return;
            }

            const validMainImages = adminMainImages.filter(img => img && img.trim() !== '');
            const finalMainImages = validMainImages.length > 0 ? validMainImages : ["https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?w=800&auto=format&fit=crop&q=80"];
            const primaryImg = finalMainImages[0];

            const activeVariantsData = adminVariantRows
                .filter(r => r.name.trim() !== '')
                .map(r => {
                    const validVImgs = (r.images || []).filter(vImg => vImg && typeof vImg === 'string' && vImg.trim() !== '');
                    return {
                        name: r.name.trim(),
                        price: parseFloat(r.price) > 0 ? parseFloat(r.price) : null,
                        original_price: parseFloat(r.origPrice) > 0 ? parseFloat(r.origPrice) : null,
                        image: validVImgs.length > 0 ? validVImgs[0] : null,
                        images: validVImgs
                    };
                });

            const variantsString = activeVariantsData.map(v => v.name).join(', ');
            
            // Trik Cerdas: Sisipkan custom_badge dan stock ke dalam description agar tidak perlu mengubah struktur Database Supabase
            let finalDescToSave = desc;
            let headerTags = '';
            if (customBadge) headerTags += `[BADGE:${customBadge}]`;
            if (stockInput !== '') headerTags += `[STOCK:${stockInput}]`;
            
            if (headerTags !== '') {
                finalDescToSave = `${headerTags}\n${desc}`;
            }

            const productPayload = {
                title: title,
                price: price,
                original_price: origPrice,
                category: category,
                image: primaryImg,
                images: finalMainImages,
                description: finalDescToSave || "Deskripsi produk.",
                variants_data: activeVariantsData,
                variants: variantsString,
                rating: ratingVal,
                sold: soldVal
            };

            if (!isCanvasPreview && supabaseClient) {
                Swal.fire({
                    title: 'Menyimpan ke Supabase...',
                    text: 'Sedang memproses data ke database...',
                    allowOutsideClick: false,
                    didOpen: () => { Swal.showLoading(); }
                });

                try {
                    if (editingProductId) {
                        const { error } = await supabaseClient
                            .from('products')
                            .update(productPayload)
                            .eq('id', editingProductId);
                        if (error) throw error;
                    } else {
                        const { error } = await supabaseClient
                            .from('products')
                            .insert([productPayload]);
                        if (error) throw error;
                    }
                    Swal.fire({ icon: 'success', title: 'Berhasil Disimpan ke Supabase Database!', toast: true, position: 'bottom-end', timer: 2500, showConfirmButton: false });
                    await loadProducts();
                } catch (err) {
                    console.error("Supabase Save Error:", err);
                    Swal.fire({ icon: 'error', title: 'Gagal Menyimpan ke Database', text: err.message || 'Periksa koneksi atau skema tabel Supabase. Pastikan kolom original_price telah ditambahkan.' });
                    return;
                }
            } else {
                if (editingProductId) {
                    const index = globalProducts.findIndex(p => String(p.id) === String(editingProductId));
                    if (index !== -1) {
                        globalProducts[index] = {
                            ...globalProducts[index],
                            ...productPayload,
                            description: desc, // Kembalikan desc bersih untuk UI preview
                            custom_badge: customBadge,
                            stock: stockInput !== '' ? parseInt(stockInput, 10) : null,
                            id: editingProductId
                        };
                    }
                } else {
                    globalProducts.unshift({
                        ...productPayload,
                        description: desc,
                        custom_badge: customBadge,
                        stock: stockInput !== '' ? parseInt(stockInput, 10) : null,
                        id: Date.now()
                    });
                }
                Swal.fire({ icon: 'success', title: 'Produk Tersimpan (Mode Preview)', toast: true, position: 'bottom-end', timer: 2000, showConfirmButton: false });
                renderProducts();
            }

            cancelEditProduct();
            renderAdminProductList();
        }

        async function deleteProduct(id) {
            const confirmDelete = await Swal.fire({
                title: 'Hapus Produk?',
                text: "Data produk ini akan dihapus dari sistem.",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#e53e3e',
                cancelButtonColor: '#6b7280',
                confirmButtonText: 'Ya, Hapus!',
                cancelButtonText: 'Batal'
            });

            if (!confirmDelete.isConfirmed) return;

            if (!isCanvasPreview && supabaseClient) {
                try {
                    const { error } = await supabaseClient.from('products').delete().eq('id', id);
                    if (error) throw error;
                    Swal.fire({ icon: 'success', title: 'Produk Terhapus dari Supabase DB!', toast: true, position: 'bottom-end', timer: 2000, showConfirmButton: false });
                    await loadProducts();
                } catch (err) {
                    console.error("Supabase Delete Error:", err);
                    Swal.fire({ icon: 'error', title: 'Gagal Menghapus', text: err.message });
                }
            } else {
                globalProducts = globalProducts.filter(p => String(p.id) !== String(id));
                if (String(editingProductId) === String(id)) {
                    cancelEditProduct();
                }
                renderProducts();
                renderAdminProductList();
                Swal.fire({ icon: 'success', title: 'Produk Terhapus (Mode Preview)', toast: true, position: 'bottom-end', timer: 2000, showConfirmButton: false });
            }
        }

        async function saveCurrencySettings() {
            currentCurrency = document.getElementById('admin-currency-select').value;
            const rate = parseFloat(document.getElementById('admin-exchange-rate').value);
            if (!isNaN(rate) && rate > 0) {
                exchangeRate = rate;
            }

            shopSettings.currency = currentCurrency;
            shopSettings.exchangeRate = exchangeRate;

            try {
                localStorage.setItem('serprima_shop_settings', JSON.stringify(shopSettings));
            } catch(e) { console.warn("Local storage save error:", e); }

            if (!isCanvasPreview && supabaseClient) {
                try {
                    await supabaseClient.from('shop_settings').upsert({ id: 1, settings_data: shopSettings, updated_at: new Date().toISOString() });
                } catch(e) { console.warn("Currency settings DB save notice:", e); }
            }

            // Memperbarui UI di semua lini aplikasi secara instan
            renderProducts();
            renderCartItems();
            renderAdminProductList();
            renderAdminOrdersTable();

            Swal.fire({
                icon: 'success',
                title: 'Konversi Global Diterapkan!',
                text: `Mata Uang: ${currentCurrency} | Kurs: 1 USD = ${exchangeRate} IDR. Seluruh harga di toko Anda kini diperbarui.`,
                toast: true,
                position: 'bottom-end',
                timer: 4000,
                showConfirmButton: false
            });
        }

        async function saveBannerSettings() {
            bannerData.tag = document.getElementById('admin-banner-tag').value.trim() || "PROMO LORON NE'E NIAN";
            bannerData.title = document.getElementById('admin-banner-title').value.trim() || "Sosa Fasil, Lais no Seguru 100%";
            bannerData.subtitle = document.getElementById('admin-banner-sub').value.trim() || "Produtu sira ne'ebé auténtiku no ho kualidade aas";

            const validImgs = adminBannerImages.filter(img => img && img.trim() !== '');
            if (validImgs.length > 0) {
                bannerData.images = validImgs;
            }

            shopSettings.bannerData = bannerData;

            try {
                localStorage.setItem('serprima_shop_settings', JSON.stringify(shopSettings));
            } catch(e) { console.warn("Local storage save error:", e); }

            if (!isCanvasPreview && supabaseClient) {
                try {
                    await supabaseClient.from('shop_settings').upsert({ id: 1, settings_data: shopSettings, updated_at: new Date().toISOString() });
                } catch(e) { console.warn("Banner settings DB save notice:", e); }
            }

            currentBannerIndex = 0;
            await renderHeroBanner();

            Swal.fire({ 
                icon: 'success', 
                title: 'Banner Slider Berhasil Disimpan ke Database!', 
                text: 'URL foto dan teks promo banner telah diperbarui di sistem.', 
                toast: true, 
                position: 'bottom-end', 
                timer: 2500, 
                showConfirmButton: false 
            });
        }

        async function handleBrandLogoUpload(event) {
            const file = event.target.files[0];
            if (!file) return;

            Swal.fire({ title: 'Memproses Logo...', text: 'Mengkompresi gambar logo...', allowOutsideClick: false, didOpen: () => { Swal.showLoading(); } });

            try {
                // Logo selalu menggunakan setting 'high' agar tetap jernih dan tajam
                const dataUrl = await compressUploadedImage(file, 'high');
                const logoInput = document.getElementById('admin-brand-logo-url');
                if (logoInput) {
                    logoInput.value = dataUrl;
                }
                shopSettings.brandLogoUrl = dataUrl;
                previewBrandLogoAdmin(dataUrl);
            } catch (e) {
                console.error("Logo compression error:", e);
                Swal.fire({ icon: 'error', title: 'Gagal', text: 'Gagal memproses gambar Logo.' });
            }
            Swal.close();
        }

        function previewBrandLogoAdmin(url) {
            const previewBox = document.getElementById('admin-logo-preview-box');
            if (!previewBox) return;

            const t = translations[currentLang] || translations['tl'];
            const previewLbl = t.admin_social_logo_preview || 'Preview Logo:';
            const emptyLbl = t.admin_social_logo_empty || 'Belum ada logo terpasang (Menggunakan ikon default)';

            if (url && url.trim() !== '') {
                previewBox.innerHTML = `
                    <span class="font-bold">${previewLbl}</span>
                    <img src="${url}" onerror="this.onerror=null; this.src='';" class="h-10 max-w-[150px] object-contain rounded bg-white border p-1">
                `;
            } else {
                previewBox.innerHTML = `<span class="italic text-gray-400">${emptyLbl}</span>`;
            }
        }

        async function saveSocialSettings() {
            const brandNameInput = document.getElementById('admin-brand-name').value.trim();
            if (brandNameInput) {
                shopSettings.brandName = brandNameInput;
            }

            const themeColorInput = document.getElementById('admin-theme-color-input').value;
            shopSettings.themeColor = themeColorInput || '#e53e3e';

            const logoUrlInput = document.getElementById('admin-brand-logo-url').value.trim();
            shopSettings.brandLogoUrl = logoUrlInput;

            const imageCompInput = document.getElementById('admin-image-compression').value;
            shopSettings.imageCompression = imageCompInput || 'medium';

            shopSettings.copyrightText = document.getElementById('admin-footer-copy-text').value;
            shopSettings.systemCraftedText = document.getElementById('admin-footer-crafted-text').value;

            shopSettings.socialWa = document.getElementById('admin-social-wa').value;
            shopSettings.socialFb = document.getElementById('admin-social-fb').value;
            shopSettings.socialIg = document.getElementById('admin-social-ig').value;
            shopSettings.socialYt = document.getElementById('admin-social-yt').value;
            shopSettings.socialTiktok = document.getElementById('admin-social-tiktok').value;
            shopSettings.socialWeb = document.getElementById('admin-social-web').value;
            shopSettings.socialEmail = document.getElementById('admin-social-email').value;
            shopSettings.socialPhone = document.getElementById('admin-social-phone').value;
            shopSettings.socialMap = document.getElementById('admin-social-map').value;
            shopSettings.socialGdrive = document.getElementById('admin-social-gdrive').value;

            // Save Payment Methods & QR Codes
            const validPaymentMethods = adminPaymentMethods.filter(pm => {
                const name = (typeof pm === 'object' && pm !== null) ? pm.name : String(pm);
                return name && name.trim() !== '';
            }).map(pm => {
                if (typeof pm === 'object' && pm !== null) {
                    return { name: pm.name.trim(), qrCode: pm.qrCode ? pm.qrCode.trim() : '' };
                } else {
                    return { name: String(pm).trim(), qrCode: '' };
                }
            });

            if (validPaymentMethods.length > 0) {
                shopSettings.paymentMethods = validPaymentMethods;
            }

            const validExpeditions = adminExpeditions.filter(ex => ex && ex.trim() !== '');
            if (validExpeditions.length > 0) {
                shopSettings.expeditions = validExpeditions;
            }

            const validCategories = adminCategories.filter(cat => cat && cat.trim() !== '');
            if (validCategories.length > 0) {
                shopSettings.categories = validCategories;
            }

            applyBrandSettings();
            await preloadCategoryTranslations(currentLang);

            try {
                localStorage.setItem('serprima_shop_settings', JSON.stringify(shopSettings));
            } catch(e) { console.warn("Local storage save error:", e); }

            if (!isCanvasPreview && supabaseClient) {
                try {
                    await supabaseClient.from('shop_settings').upsert({ id: 1, settings_data: shopSettings, updated_at: new Date().toISOString() });
                } catch(e) { console.warn("Shop settings DB save notice:", e); }
            }

            Swal.fire({ 
                icon: 'success', 
                title: 'Pengaturan Berhasil Disimpan!', 
                text: 'Nama Loja, Tema Warna, Sosmed, Metode Pembayaran, QR Code Scan, dan Kurir telah diperbarui.', 
                toast: true, 
                position: 'bottom-end', 
                timer: 2500, 
                showConfirmButton: false 
            });
        }

        function filterCategory(cat) {
            currentCategory = cat;
            document.querySelectorAll('.cat-btn').forEach(btn => {
                btn.classList.remove('bg-serprima', 'text-white');
                btn.classList.add('bg-white', 'text-gray-700');
            });

            // Re-render UI Filter Categories for visual update active state
            renderClientCategories();
            renderProducts();
        }

        async function changeLanguage(lang) {
            currentLang = lang;
            const t = translations[lang] || translations['tl'];

            // Translasi dinamis Meta Tags (SEO & Sharing)
            const metaTitle = t.meta_title || (shopSettings.brandName + " - Belanja Mudah & Cepat");
            const metaDesc = t.meta_desc || "Temukan berbagai produk impianmu dengan penawaran terbaik dan harga termurah.";
            
            if (!activeModalProduct) {
                document.title = metaTitle;
                const ogTitle = document.querySelector('meta[property="og:title"]');
                if (ogTitle) ogTitle.setAttribute("content", metaTitle);
                
                const ogDesc = document.querySelector('meta[property="og:description"]');
                const normDesc = document.querySelector('meta[name="description"]');
                if (ogDesc) ogDesc.setAttribute("content", metaDesc);
                if (normDesc) normDesc.setAttribute("content", metaDesc);
            }

            // Translasi dinamis kategori custom secara sinkron sebelum dirender ke layar
            await preloadCategoryTranslations(lang);
            await preloadBadgeTranslations(lang);

            document.querySelectorAll('[data-i18n]').forEach(el => {
                const key = el.getAttribute('data-i18n');
                if (t[key]) {
                    el.innerText = t[key];
                }
            });

            document.querySelectorAll('[data-i18n-placeholder]').forEach(el => {
                const key = el.getAttribute('data-i18n-placeholder');
                if (t[key]) {
                    el.setAttribute('placeholder', t[key]);
                }
            });

            if (activeModalProduct) {
                const modalCatEl = document.getElementById('modal-product-category');
                if (modalCatEl) {
                    modalCatEl.innerText = getLocalizedCategoryName(activeModalProduct.category) || 'Detail Produtu';
                }
            }

            renderClientCategories();
            renderProducts();
            renderHeroBanner();

            // Re-render Admin Tables secara Real-Time jika Admin sedang login
            if (adminState && adminState.isLoggedIn) {
                renderAdminOrdersTable();
                renderAdminProductList();
                renderAdminPaymentMethods();
                renderAdminExpeditions();
                renderAdminCategories();
                const logoUrl = document.getElementById('admin-brand-logo-url') ? document.getElementById('admin-brand-logo-url').value : '';
                previewBrandLogoAdmin(logoUrl);
            }
        }

        function handleSearch() {
            const query = document.getElementById('search-input').value.toLowerCase();
            const cards = document.querySelectorAll('#product-grid > div');

            cards.forEach(card => {
                const title = card.querySelector('h3').innerText.toLowerCase();
                if (title.includes(query)) {
                    card.classList.remove('hidden');
                } else {
                    card.classList.add('hidden');
                }
            });
        }

        function showSection(section) {
            if (section === 'home') {
                window.location.href = window.location.pathname;
            } else {
                window.scrollTo({ top: 0, behavior: 'smooth' });
            }
        }

        function scrollToCatalog() {
            document.getElementById('product-grid').scrollIntoView({ behavior: 'smooth' });
        }

        window.onload = async function() {
            startSplashGreetingCycle();
            applyDarkMode();
            applyThemeColor(shopSettings.themeColor);
            
            // Sistem akan menarik data Logo dan Nama dari DB saat memuat
            await loadShopSettingsFromDB(); 
            
            await preloadCategoryTranslations(currentLang);
            await loadProducts();
            updateCartBadge();
            autoDetectClientLocation();
            await renderHeroBanner();
            applyBrandSettings();
            renderAdminMainImages();
            renderAdminVariantRows();
            renderAdminBannerImages();
            renderAdminPaymentMethods();
            renderAdminExpeditions();
            renderAdminCategories();
            previewBrandLogoAdmin(shopSettings.brandLogoUrl);

            // Efek Animasi Menghilangkan Splash Screen setelah semua data siap
            setTimeout(() => {
                const splash = document.getElementById('splash-screen');
                if (splash) {
                    splash.style.opacity = '0';
                    if (splashGreetingInterval) clearInterval(splashGreetingInterval);
                    setTimeout(() => {
                        splash.classList.add('hidden');
                    }, 700); // Waktu tunggu agar efek transisi pudar (fade-out) selesai
                }
            }, 2500); // Memberikan durasi tayang yang pas untuk rotasi ucapan berbagai bahasa
        };
    </script>
</body>
</html>
