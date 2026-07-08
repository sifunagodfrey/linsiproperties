{{-- -------------------
     Topbar (Linsi Properties Admin)
------------------- --}}
<header class="bg-white text-text border-b border-border shadow-sm px-6 h-16 flex items-center justify-between">

    <div class="flex items-center gap-4 w-full max-w-xl">
        <button @click="toggleSidebar()" class="text-text hover:text-primary transition lg:hidden">
            <i class="fa-solid fa-bars text-lg"></i>
        </button>
    </div>

    <div class="flex items-center gap-5">

        {{-- Inquiries badge --}}
        <a href="{{ route('manage.inquiries.index') }}" class="relative text-primary hover:text-primary/80 transition" title="New inquiries">
            <i class="fa-regular fa-envelope text-lg"></i>
            @if (($unreadMessages ?? 0) > 0)
                <span class="absolute -top-1.5 -right-1.5 min-w-[16px] h-4 bg-red-500 rounded-full text-white text-[10px] font-bold flex items-center justify-center px-0.5">
                    {{ $unreadMessages > 99 ? '99+' : $unreadMessages }}
                </span>
            @endif
        </a>

        {{-- Pending visit bookings badge --}}
        <a href="{{ route('manage.bookings.index') }}" class="relative text-primary hover:text-primary/80 transition" title="Pending visit bookings">
            <i class="fa-regular fa-calendar-check text-lg"></i>
            @if (($openTickets ?? 0) > 0)
                <span class="absolute -top-1.5 -right-1.5 min-w-[16px] h-4 bg-red-500 rounded-full text-white text-[10px] font-bold flex items-center justify-center px-0.5">
                    {{ $openTickets > 99 ? '99+' : $openTickets }}
                </span>
            @endif
        </a>

        {{-- User dropdown --}}
        <div x-data="{ open: false }" class="relative">
            <button @click="open = !open" class="flex items-center gap-2 text-text hover:text-primary transition">
                <div class="w-8 h-8 rounded-full bg-border flex items-center justify-center">
                    <i class="fa-regular fa-user text-sm"></i>
                </div>
                <span class="hidden md:inline text-sm font-medium">{{ Auth::user()->name ?? 'Admin' }}</span>
                <i class="fa-solid fa-chevron-down text-xs text-muted"></i>
            </button>

            <div x-show="open" @click.outside="open = false" x-transition x-cloak
                class="absolute right-0 mt-2 w-48 bg-white border border-border rounded-[11px] shadow-lg z-50 text-text overflow-hidden">
                <a href="{{ route('manage.settings.index') }}" class="block px-4 py-2 hover:bg-border transition text-sm">
                    <i class="fa-solid fa-sliders w-4 mr-1"></i> Settings
                </a>
                <hr class="border-border">
                <form method="POST" action="{{ route('logout') }}">
                    @csrf
                    <button type="submit" class="w-full text-left px-4 py-2 text-red-500 hover:bg-border transition text-sm">
                        <i class="fa-solid fa-right-from-bracket w-4 mr-1"></i> Logout
                    </button>
                </form>
            </div>
        </div>

    </div>
</header>
