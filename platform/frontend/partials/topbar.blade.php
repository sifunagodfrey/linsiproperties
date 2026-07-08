{{-- -------------------
     Top Bar
     Desktop: About Us, Contact Us and a mortgage calculator link on
     the left; phone, email and WhatsApp on the right.
     Mobile: email only.
------------------- --}}
<div class="hidden md:block w-full bg-primary text-white text-xs">
    <div class="max-w-7xl mx-auto px-4 py-2 flex items-center justify-between gap-3">

        <div class="flex items-center gap-4 min-w-0">
            <a href="{{ route('frontend.about') }}" class="hidden md:inline hover:opacity-80 transition whitespace-nowrap">About Us</a>
            <span class="hidden md:inline opacity-40">|</span>
            <a href="{{ route('frontend.contact') }}" class="hidden md:inline hover:opacity-80 transition whitespace-nowrap">Contact Us</a>
            <span class="hidden md:inline opacity-40">|</span>
            <a href="{{ route('frontend.mortgage-calculator') }}" class="hidden md:inline hover:opacity-80 transition whitespace-nowrap">Mortgage Calculator</a>

            @if (($site['email'] ?? null))
                <a href="mailto:{{ $site['email'] }}" class="flex md:hidden items-center gap-1.5 hover:opacity-80 transition min-w-0">
                    <i class="fas fa-envelope text-xs flex-shrink-0"></i>
                    <span class="truncate">{{ $site['email'] }}</span>
                </a>
            @endif
        </div>

        <div class="flex items-center gap-4 flex-shrink-0">
            @if (($site['email'] ?? null))
                <a href="mailto:{{ $site['email'] }}" class="hidden md:flex items-center gap-1.5 hover:opacity-80 transition">
                    <i class="fas fa-envelope text-xs"></i>
                    <span>{{ $site['email'] }}</span>
                </a>
            @endif

            @if (($site['phone'] ?? null))
                <a href="{{ $site['phone_href'] }}" class="flex items-center gap-1.5 hover:opacity-80 transition">
                    <i class="fas fa-phone-alt text-xs"></i>
                    <span class="whitespace-nowrap">{{ $site['phone'] }}</span>
                </a>
            @endif

            @if (($site['whatsapp_url'] ?? null))
                <a href="{{ $site['whatsapp_url'] }}" target="_blank" rel="noopener" class="hidden md:flex items-center gap-1.5 hover:opacity-80 transition">
                    <i class="fab fa-whatsapp text-sm"></i>
                    <span>WhatsApp</span>
                </a>
            @endif
        </div>
    </div>
</div>
