{{-- -------------------
     Frontend Header
------------------- --}}

<header x-data="{ open: false }" class="w-full border-b border-border text-text relative" style="background-color: #F9FAFB;">

    <div class="max-w-7xl mx-auto px-4 py-3 flex flex-wrap items-center gap-3">

        {{-- Logo --}}
        <a href="{{ route('frontend.home') }}" class="flex items-center flex-shrink-0">
            <img src="{{ url('public/images/linsi-properties-logo.png') }}" alt="Linsi Properties"
                class="h-10 w-auto">
        </a>

        {{-- Search Bar (desktop only) --}}
        <div x-data="{
            q: '{{ addslashes(request('q', '')) }}',
            results: [],
            open: false,
            timer: null,
            fetch() {
                clearTimeout(this.timer);
                if (this.q.length < 2) {
                    this.results = [];
                    this.open = false;
                    return;
                }
                this.timer = setTimeout(() => {
                    axios.get('{{ route('frontend.search.suggestions') }}', { params: { q: this.q } })
                        .then(r => {
                            this.results = r.data;
                            this.open = this.results.length > 0;
                        })
                        .catch(() => {});
                }, 280);
            },
            close() { this.open = false; }
        }" @click.outside="close" class="relative flex-1 min-w-0 hidden md:block">

            <form action="{{ route('frontend.search') }}" method="GET" @submit="close" class="flex items-center">

                <input type="text" name="q" x-model="q" @input="fetch" @keydown.escape="close"
                    placeholder="Search by location, title or keyword..." autocomplete="off"
                    class="flex-1 px-4 py-2.5 border border-border rounded-l-full outline-none text-sm focus:border-primary">

                <button type="submit"
                    class="px-4 py-2.5 bg-primary text-white rounded-r-full hover:opacity-90 transition flex-shrink-0">
                    <i class="fas fa-search"></i>
                </button>
            </form>

            {{-- Predictive dropdown --}}
            <div x-show="open" x-cloak
                class="absolute top-full left-0 right-0 mt-1.5 bg-white border border-border rounded-[11px] shadow-xl z-[200] overflow-hidden">

                <template x-for="item in results" :key="item.id">
                    <a :href="'{{ url('properties') }}/' + item.slug" @click="close"
                        class="flex items-center gap-3 px-4 py-2.5 hover:bg-secondary transition group">

                        <div class="w-10 h-10 rounded-lg bg-gray-100 flex-shrink-0 overflow-hidden flex items-center justify-center">
                            <img x-show="item.thumb" :src="item.thumb" :alt="item.name" class="w-full h-full object-cover">
                        </div>

                        <div class="flex-1 min-w-0">
                            <p class="text-sm font-medium text-text truncate group-hover:text-primary transition" x-text="item.name"></p>
                            <p class="text-xs text-muted truncate" x-show="item.category" x-text="item.category"></p>
                        </div>

                        <span class="text-xs font-semibold text-primary flex-shrink-0" x-text="item.price_display"></span>
                    </a>
                </template>

                <a :href="'{{ route('frontend.search') }}?q=' + encodeURIComponent(q)"
                    class="flex items-center gap-2 px-4 py-3 border-t border-border text-xs font-semibold text-primary hover:bg-secondary transition">
                    <i class="fas fa-search text-[10px]"></i>
                    <span>See all results for &ldquo;<span x-text="q"></span>&rdquo;</span>
                </a>
            </div>
        </div>

        {{-- Right side nav (desktop) --}}
        <nav class="hidden lg:flex items-center gap-5 text-sm font-semibold ml-auto">
            <a href="{{ route('frontend.for-sale') }}" class="hover:text-primary transition {{ request()->routeIs('frontend.for-sale') ? 'text-primary' : '' }}">For Sale</a>
            <a href="{{ route('frontend.for-rent') }}" class="hover:text-primary transition {{ request()->routeIs('frontend.for-rent') ? 'text-primary' : '' }}">For Rent</a>
            <a href="{{ route('frontend.locations') }}" class="hover:text-primary transition {{ request()->routeIs('frontend.locations*') ? 'text-primary' : '' }}">Locations</a>
            <a href="{{ route('frontend.agents') }}" class="hover:text-primary transition {{ request()->routeIs('frontend.agents*') ? 'text-primary' : '' }}">Agents</a>
        </nav>

        {{-- Contact action + mobile toggle --}}
        <div class="flex items-center gap-3 flex-shrink-0 {{ request()->routeIs('frontend.for-sale', 'frontend.for-rent', 'frontend.locations*', 'frontend.agents*') ? '' : 'ml-auto' }}">

            <a href="{{ route('frontend.contact') }}"
                class="hidden md:inline-flex items-center gap-2 text-sm font-semibold text-white bg-primary rounded-full px-4 py-2 hover:opacity-90 transition">
                <i class="fas fa-phone-alt text-xs"></i>
                <span>Contact Us</span>
            </a>

            {{-- Mobile menu toggle --}}
            <button @click="open = !open" class="lg:hidden text-text text-lg" aria-label="Menu">
                <i class="fas fa-bars" x-show="!open"></i>
                <i class="fas fa-times" x-show="open" x-cloak></i>
            </button>

        </div>

        {{-- Mobile search bar --}}
        <div class="w-full md:hidden">
            <form action="{{ route('frontend.search') }}" method="GET" class="flex items-center">
                <input type="text" name="q" value="{{ request('q') }}" placeholder="Search by location, title or keyword..."
                    autocomplete="off"
                    class="flex-1 px-4 py-2.5 border border-border rounded-l-full outline-none text-sm focus:border-primary">
                <button type="submit" class="px-4 py-2.5 bg-primary text-white rounded-r-full hover:opacity-90 transition flex-shrink-0">
                    <i class="fas fa-search"></i>
                </button>
            </form>
        </div>

    </div>

    {{-- Mobile nav drawer --}}
    <div x-show="open" x-cloak class="w-full bg-white border-t border-border lg:hidden z-50 shadow-md">
        <div class="flex flex-col px-4 py-4 space-y-1 text-sm">

            <a href="{{ route('frontend.home') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.home') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-house w-4"></i> Home
            </a>
            <a href="{{ route('frontend.for-sale') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.for-sale') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-tag w-4"></i> For Sale
            </a>
            <a href="{{ route('frontend.for-rent') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.for-rent') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-key w-4"></i> For Rent
            </a>
            <a href="{{ route('frontend.property-categories') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.property-categories*') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-table-cells-large w-4"></i> Property Types
            </a>
            <a href="{{ route('frontend.locations') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.locations*') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-location-dot w-4"></i> Locations
            </a>
            <a href="{{ route('frontend.agents') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.agents*') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-id-badge w-4"></i> Agents
            </a>
            <a href="{{ route('frontend.mortgage-calculator') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.mortgage-calculator') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-calculator w-4"></i> Mortgage Calculator
            </a>
            <a href="{{ route('frontend.blog') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.blog*') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-newspaper w-4"></i> Blog
            </a>
            <a href="{{ route('frontend.contact') }}" class="flex items-center gap-3 px-3 py-2.5 rounded-lg {{ request()->routeIs('frontend.contact') ? 'bg-secondary text-primary font-semibold' : 'text-gray-700 hover:bg-gray-50' }}">
                <i class="fas fa-envelope w-4"></i> Contact
            </a>

            <div class="border-t border-gray-100 pt-2 mt-1 space-y-1">
                <a href="{{ route('frontend.contact') }}" class="block px-4 py-2.5 bg-primary text-white rounded-full text-center font-semibold">
                    Contact Us
                </a>
            </div>

        </div>
    </div>

</header>
