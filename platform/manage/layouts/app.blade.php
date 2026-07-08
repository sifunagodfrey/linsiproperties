{{-- -------------------
     App Layout (Linsi Properties Admin)
------------------- --}}
<!DOCTYPE html>
<html lang="en" x-data="layout()" x-init="init()" :class="{ 'dark': darkMode }">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Linsi Properties Admin')</title>
    <link rel="icon" type="image/png" href="{{ url('public/images/linsi-properties-icon.png') }}">
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    @stack('styles')
</head>

<body class="bg-[#F3F4F6] text-text overflow-hidden transition-colors duration-300">

    <div class="h-screen flex">

        <aside class="h-full">
            @include('manage.partials.sidebar')
        </aside>

        <div class="flex-1 flex flex-col h-full">

            <div class="shrink-0">
                @include('manage.partials.topbar')
            </div>

            <main class="relative flex-1 overflow-y-auto p-6 no-scrollbar bg-[#F3F4F6]">
                <div id="page-loader"
                    class="absolute inset-0 z-[999] flex items-center justify-center
                           bg-white/80 dark:bg-gray-900/80 backdrop-blur-sm
                           transition-opacity duration-300">
                    <div class="w-10 h-10 rounded-full border-4 border-primary/20 border-t-primary animate-spin"></div>
                </div>
                @yield('content')
            </main>
        </div>
    </div>

    @stack('scripts')

    <script>
        const loader = document.getElementById('page-loader');
        window.addEventListener('load', () => {
            loader.style.opacity = '0';
            loader.style.pointerEvents = 'none';
            setTimeout(() => loader.style.display = 'none', 300);
        });
        document.addEventListener('click', (e) => {
            const link = e.target.closest('a');
            if (link && link.href && !link.href.startsWith('#') && !link.href.startsWith('javascript') && link.target !== '_blank') {
                loader.style.display = 'flex';
                loader.style.opacity = '1';
            }
        });
        document.addEventListener('submit', () => {
            loader.style.display = 'flex';
            loader.style.opacity = '1';
        });

        function layout() {
            return {
                darkMode: false,
                sidebarOpen: window.innerWidth >= 1024,
                init() {
                    this.darkMode = false;
                },
                toggleSidebar() {
                    this.sidebarOpen = !this.sidebarOpen;
                },
            };
        }
    </script>
</body>

</html>
