{{-- -------------------
     Sidebar (Linsi Properties Admin)
------------------- --}}
@php
    $linkBase   = 'flex items-center gap-3 px-4 py-2.5 rounded-xl text-sm transition';
    $linkActive = 'bg-primary text-white';
    $linkIdle   = 'text-muted hover:bg-border/50 hover:text-text';
@endphp

<div class="h-full w-64 bg-white border-r border-border flex flex-col"
     :class="sidebarOpen ? 'block' : 'hidden lg:flex'">

    {{-- Brand --}}
    <div class="h-16 flex items-center gap-2 px-5 border-b border-border shrink-0">
        <img src="{{ url('public/images/linsi-properties-logo.png') }}" alt="Linsi Properties" class="h-8 w-auto">
    </div>

    {{-- Nav --}}
    <nav class="flex-1 overflow-y-auto no-scrollbar p-3 space-y-1">

        <a href="{{ route('manage.dashboard.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.dashboard.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-gauge w-5 text-center"></i> Dashboard
        </a>

        <p class="px-4 pt-4 pb-1 text-[11px] font-semibold uppercase tracking-wide text-muted">Listings</p>

        <a href="{{ route('manage.properties.listings.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.properties.listings.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-building w-5 text-center"></i> Properties
        </a>
        <a href="{{ route('manage.properties.categories.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.properties.categories.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-layer-group w-5 text-center"></i> Categories
        </a>
        <a href="{{ route('manage.properties.subcategories.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.properties.subcategories.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-sitemap w-5 text-center"></i> Subcategories
        </a>
        <a href="{{ route('manage.properties.labels.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.properties.labels.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-tag w-5 text-center"></i> Labels
        </a>
        <a href="{{ route('manage.properties.features.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.properties.features.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-list-check w-5 text-center"></i> Features
        </a>
        <a href="{{ route('manage.properties.locations.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.properties.locations.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-location-dot w-5 text-center"></i> Locations
        </a>

        <p class="px-4 pt-4 pb-1 text-[11px] font-semibold uppercase tracking-wide text-muted">Leads</p>

        <a href="{{ route('manage.inquiries.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.inquiries.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-envelope-open-text w-5 text-center"></i> Inquiries
            @if (($unreadMessages ?? 0) > 0)
                <span class="ml-auto bg-red-500 text-white text-[10px] font-bold rounded-full px-2 py-0.5">{{ $unreadMessages }}</span>
            @endif
        </a>
        <a href="{{ route('manage.bookings.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.bookings.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-calendar-check w-5 text-center"></i> Visit Bookings
            @if (($openTickets ?? 0) > 0)
                <span class="ml-auto bg-red-500 text-white text-[10px] font-bold rounded-full px-2 py-0.5">{{ $openTickets }}</span>
            @endif
        </a>
        <a href="{{ route('manage.agents.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.agents.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-id-badge w-5 text-center"></i> Agents
        </a>

        <p class="px-4 pt-4 pb-1 text-[11px] font-semibold uppercase tracking-wide text-muted">Content</p>

        <a href="{{ route('manage.blogs.posts.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.blogs.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-newspaper w-5 text-center"></i> Blog
        </a>
        <a href="{{ route('manage.content.pages.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.content.pages.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-file-lines w-5 text-center"></i> Pages
        </a>
        <a href="{{ route('manage.content.faqs.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.content.faqs.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-circle-question w-5 text-center"></i> FAQs
        </a>
        <a href="{{ route('manage.content.banners.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.content.banners.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-images w-5 text-center"></i> Homepage Sliders
        </a>

        <p class="px-4 pt-4 pb-1 text-[11px] font-semibold uppercase tracking-wide text-muted">System</p>

        <a href="{{ route('manage.settings.index') }}"
           class="{{ $linkBase }} {{ request()->routeIs('manage.settings.*') ? $linkActive : $linkIdle }}">
            <i class="fa-solid fa-gear w-5 text-center"></i> Settings
        </a>

    </nav>

    {{-- Footer --}}
    <div class="p-3 border-t border-border shrink-0">
        <a href="{{ url('/') }}" target="_blank" class="{{ $linkBase }} {{ $linkIdle }}">
            <i class="fa-solid fa-arrow-up-right-from-square w-5 text-center"></i> View Website
        </a>
    </div>

</div>
