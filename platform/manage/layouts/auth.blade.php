{{-- ---------------
-- Admin Auth Layout
-- Standalone layout for admin login and 2FA pages.
-- No sidebar/topbar - pre-authentication context.
-- --------------- --}}
<!DOCTYPE html>
<html lang="en">

<head>

    {{-- ---------------
    -- Meta
    -- --------------- --}}
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Linsi Properties Admin')</title>

    {{-- Favicon --}}
    <link rel="icon" type="image/png" href="{{ url('public/images/linsi-properties-icon.png') }}">

    {{-- ---------------
    -- Assets (CSS + JS via Vite)
    -- --------------- --}}
    @vite(['resources/css/app.css', 'resources/js/app.js'])

    {{-- ---------------
    -- Page-level styles
    -- --------------- --}}
    @stack('styles')

    <style>
        /* ---------------
         * Full-page blurred background image
         * --------------- */
        .admin-auth-bg {
            background: url('{{ url('public/images/linsi-properties-seo-image.jpg') }}') no-repeat center center fixed;
            background-size: cover;
        }
    </style>

</head>

<body class="admin-auth-bg min-h-screen flex items-center justify-center py-12">

    <div class="w-full px-4">
        @yield('content')
    </div>

    {{-- ---------------
    -- Scripts
    -- --------------- --}}
    @stack('scripts')

</body>

</html>
