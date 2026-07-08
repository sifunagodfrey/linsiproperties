{{-- -------------------
     Client Layout
     A slimmed down "My Account" portal: dashboard, inquiries, visit
     bookings and account settings.
------------------- --}}
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>@yield('title', 'My Account - Linsi Properties')</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="icon" type="image/png" href="{{ url('public/images/linsi-properties-icon.png') }}">
</head>

<body class="bg-gray-50 text-gray-800">

    {{-- Site Topbar & Header --}}
    @include('frontend.partials.topbar')
    @include('frontend.partials.header')

    @php
        $isDashboardTab = request()->routeIs('client.dashboard');
        $isInquiriesTab = request()->routeIs('client.inquiries.*');
        $isBookingsTab  = request()->routeIs('client.visit-bookings.*');
        $isAccountTab   = request()->routeIs('client.settings.*');
    @endphp

    <div class="max-w-7xl mx-auto px-4 md:px-6 pt-6 pb-16">

        <h1 class="text-xl md:text-2xl font-bold text-gray-900 mb-4 md:mb-5">My Account</h1>

        <div class="border-b border-gray-200 mb-6">
            <nav class="flex gap-6 overflow-x-auto -mb-px">

                <a href="{{ route('client.dashboard') }}"
                    class="whitespace-nowrap pb-3 text-sm font-medium border-b-2 transition-colors flex-shrink-0
                    {{ $isDashboardTab ? 'border-gray-900 text-gray-900' : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300' }}">
                    Dashboard
                </a>

                <a href="{{ route('client.inquiries.index') }}"
                    class="whitespace-nowrap pb-3 text-sm font-medium border-b-2 transition-colors flex-shrink-0
                    {{ $isInquiriesTab ? 'border-gray-900 text-gray-900' : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300' }}">
                    My Inquiries
                </a>

                <a href="{{ route('client.visit-bookings.index') }}"
                    class="whitespace-nowrap pb-3 text-sm font-medium border-b-2 transition-colors flex-shrink-0
                    {{ $isBookingsTab ? 'border-gray-900 text-gray-900' : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300' }}">
                    Visit Bookings
                </a>

                <a href="{{ route('client.settings.account') }}"
                    class="whitespace-nowrap pb-3 text-sm font-medium border-b-2 transition-colors flex-shrink-0
                    {{ $isAccountTab ? 'border-gray-900 text-gray-900' : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300' }}">
                    Account Settings
                </a>

            </nav>
        </div>

        <main class="min-w-0">
            @yield('content')
        </main>

    </div>

    {{-- Footer --}}
    @include('frontend.partials.footer')

    @stack('scripts')

</body>

</html>
