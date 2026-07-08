{{-- -------------------
     Mobile Bottom Navigation
     App-style sticky tab bar shown on small screens only
------------------- --}}
@php
    $navItem   = 'flex flex-col items-center justify-center gap-0.5 flex-1 py-1 text-[10px] font-semibold transition';
    $navActive = 'text-primary';
    $navIdle   = 'text-gray-400 hover:text-primary';
@endphp

<nav class="lg:hidden fixed bottom-0 inset-x-0 w-full z-50 bg-white border-t border-border shadow-[0_-2px_10px_rgba(0,0,0,0.06)]"
     style="padding-bottom: env(safe-area-inset-bottom);">
    <div class="flex items-stretch h-14">

        <a href="{{ route('frontend.home') }}" class="{{ $navItem }} {{ request()->routeIs('frontend.home') ? $navActive : $navIdle }}">
            <i class="fas fa-house text-base"></i>
            <span>Home</span>
        </a>

        <a href="{{ route('frontend.properties') }}" class="{{ $navItem }} {{ request()->routeIs('frontend.properties', 'frontend.for-sale', 'frontend.for-rent', 'frontend.properties.show') ? $navActive : $navIdle }}">
            <i class="fas fa-building text-base"></i>
            <span>Properties</span>
        </a>

        <a href="{{ route('frontend.search') }}" class="{{ $navItem }} {{ request()->routeIs('frontend.search') ? $navActive : $navIdle }}">
            <i class="fas fa-magnifying-glass text-base"></i>
            <span>Search</span>
        </a>

        <a href="{{ route('frontend.locations') }}" class="{{ $navItem }} {{ request()->routeIs('frontend.locations*') ? $navActive : $navIdle }}">
            <i class="fas fa-location-dot text-base"></i>
            <span>Locations</span>
        </a>

        <a href="{{ route('frontend.contact') }}" class="{{ $navItem }} {{ request()->routeIs('frontend.contact') ? $navActive : $navIdle }}">
            <i class="fas fa-envelope text-base"></i>
            <span>Contact</span>
        </a>

    </div>
</nav>

{{-- Spacer so page content is not hidden behind the fixed bar --}}
<div class="lg:hidden h-14" aria-hidden="true"></div>
