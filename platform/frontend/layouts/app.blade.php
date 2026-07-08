{{-- -------------------
     Frontend App Layout
     Every page sets its own title, meta_description, og_title,
     og_description and og_image sections so each page, including
     every property listing, shares correctly with its own preview
     image and a direct, answerable description.
------------------- --}}
<!DOCTYPE html>
<html lang="en">

<head>

    {{-- Meta --}}
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    {{-- SEO Defaults --}}
    <meta name="description" content="@yield('meta_description', 'Linsi Properties is a property listing agency specialising in land, houses, apartments and commercial property for sale and rent in Ongata Rongai, Ngong, Kiserian, Langata and Kitengela.')">
    <meta name="keywords" content="@yield('meta_keywords', 'Linsi Properties, property for sale Ongata Rongai, houses for sale Ongata Rongai, land for sale Ongata Rongai, Ngong property, Kiserian property, real estate Kajiado')">
    <meta name="author" content="Linsi Properties">
    <link rel="canonical" href="{{ url()->current() }}">
    <meta name="robots" content="index, follow">

    {{-- Open Graph - og_image is overridden per page, for example a
         property's own cover photo, so shared links always preview
         the right picture. --}}
    <meta property="og:title" content="@yield('og_title', 'Linsi Properties - Property for Sale and Rent in Ongata Rongai')">
    <meta property="og:description" content="@yield('og_description', 'Find land, houses, apartments and commercial property for sale and rent in Ongata Rongai and its environs: Ngong, Kiserian, Langata and Kitengela.')">
    <meta property="og:image" content="@yield('og_image', url('public/images/linsi-properties-seo-image.jpg'))">
    <meta property="og:type" content="@yield('og_type', 'website')">
    <meta property="og:url" content="{{ url()->current() }}">
    <meta property="og:site_name" content="Linsi Properties">

    {{-- Twitter Card - mirrors Open Graph so links preview the same way on X --}}
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="@yield('og_title', 'Linsi Properties - Property for Sale and Rent in Ongata Rongai')">
    <meta name="twitter:description" content="@yield('og_description', 'Find land, houses, apartments and commercial property for sale and rent in Ongata Rongai and its environs.')">
    <meta name="twitter:image" content="@yield('og_image', url('public/images/linsi-properties-seo-image.jpg'))">

    {{-- Structured Data - Organization, present on every page so
         answer engines always have a baseline fact sheet about the
         business. Pages can push additional schema blocks via the
         "structured_data" stack. --}}
    <script type="application/ld+json">{!! json_encode([
        '@context'    => 'https://schema.org',
        '@type'       => 'RealEstateAgent',
        'name'        => 'Linsi Properties',
        'url'         => url('/'),
        'logo'        => url('public/images/linsi-properties-logo.png'),
        'image'       => url('public/images/linsi-properties-seo-image.jpg'),
        'description' => 'Linsi Properties lists land, houses, apartments and commercial property for sale and rent in Ongata Rongai and its environs: Ngong, Kiserian, Langata and Kitengela.',
        'areaServed'  => ['Ongata Rongai', 'Ngong', 'Kiserian', 'Langata', 'Kitengela', 'Kajiado County'],
        'address'     => [
            '@type'           => 'PostalAddress',
            'addressLocality' => 'Ongata Rongai',
            'addressRegion'   => 'Kajiado',
            'addressCountry'  => 'KE',
        ],
    ], JSON_UNESCAPED_SLASHES) !!}</script>
    @stack('structured_data')

    {{-- Title --}}
    <title>@yield('title', 'Linsi Properties - Property for Sale and Rent in Ongata Rongai')</title>

    {{-- Favicon --}}
    <link rel="icon" type="image/png" href="{{ url('public/images/linsi-properties-icon.png') }}">

    {{-- Font Awesome --}}
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    {{-- CSRF Token --}}
    <meta name="csrf-token" content="{{ csrf_token() }}">

    {{-- Assets --}}
    @vite(['resources/css/app.css', 'resources/js/app.js'])

    {{-- Primary-coloured scrollbar at the browser's default width (kept inline so it applies regardless of the build) --}}
    <style>
        html { scrollbar-color: #3E4FD2 transparent; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background-color: #3E4FD2; border-radius: 9999px; }
        ::-webkit-scrollbar-thumb:hover { background-color: #8A55FF; }
        .no-scrollbar { scrollbar-width: none; -ms-overflow-style: none; }
        .no-scrollbar::-webkit-scrollbar { display: none; }
    </style>

</head>

<body class="bg-white text-gray-800 flex flex-col min-h-screen">

    {{-- Topbar --}}
    @include('frontend.partials.topbar')

    {{-- Header --}}
    @include('frontend.partials.header')

    {{-- Page Content --}}
    <main class="flex-1">
        @yield('content')
    </main>

    {{-- Footer --}}
    @include('frontend.partials.footer')

    {{-- Page scripts pushed by child views --}}
    @stack('scripts')

    @include('frontend.partials.bottom-nav')

</body>

</html>
