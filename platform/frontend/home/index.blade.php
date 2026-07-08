{{-- -------------------
     Linsi Properties Home Page
     Hero with a sliding background, featured listings, browse by
     property type, properties for sale, popular locations, recently
     listed properties, a short answer section about Linsi Properties
     for Ongata Rongai searchers, and a blog teaser.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', 'Linsi Properties - Property for Sale and Rent in Ongata Rongai')
@section('meta_description',
    'Linsi Properties lists land, houses, apartments and commercial property for sale and rent
    in Ongata Rongai and its environs: Ngong, Kiserian, Langata and Kitengela.')

    @push('structured_data')
        <script type="application/ld+json">{!! json_encode([
    '@context' => 'https://schema.org',
    '@type'    => 'FAQPage',
    'mainEntity' => [
        [
            '@type' => 'Question',
            'name'  => 'Where does Linsi Properties list property for sale and rent?',
            'acceptedAnswer' => [
                '@type' => 'Answer',
                'text'  => 'Linsi Properties lists land, houses, apartments and commercial property for sale and rent in Ongata Rongai, with further listings in Ngong, Kiserian, Langata and Kitengela, all within Kajiado County.',
            ],
        ],
        [
            '@type' => 'Question',
            'name'  => 'How do I schedule a viewing for a property?',
            'acceptedAnswer' => [
                '@type' => 'Answer',
                'text'  => 'Open any listing and use the Schedule a Visit form to pick a date and time, or call Linsi Properties directly. The listing agent will confirm your slot.',
            ],
        ],
    ],
], JSON_UNESCAPED_SLASHES) !!}</script>
    @endpush

@section('content')

    <div class="bg-[#F3F4F6]">

        {{-- ---------------
        -- Hero with sliding background and search
        -- --------------- --}}
        <section class="relative overflow-hidden" x-data="{ slide: 0 }" x-init="setInterval(() => slide = (slide + 1) % 2, 5000)">

            <div class="absolute inset-0">
                <img src="{{ url('public/images/inside-the-house.jpg') }}" alt="Interior of a Linsi Properties listing"
                    class="absolute inset-0 w-full h-full object-cover transition-opacity duration-1000"
                    :class="slide === 0 ? 'opacity-100' : 'opacity-0'">
                <img src="{{ url('public/images/land-banner-image.jpg') }}" alt="Land for sale in Ongata Rongai"
                    class="absolute inset-0 w-full h-full object-cover transition-opacity duration-1000"
                    :class="slide === 1 ? 'opacity-100' : 'opacity-0'">
                <div class="absolute inset-0 bg-black/55"></div>
            </div>

            <div class="relative max-w-7xl mx-auto px-4 py-16 md:py-20 flex flex-col items-start justify-center">
                <h1 class="text-white text-3xl md:text-5xl font-bold leading-tight max-w-2xl mb-4">
                    Property for Sale and Rent in Ongata Rongai
                </h1>
                <p class="text-white/90 text-sm md:text-base max-w-xl mb-8">
                    Browse land, houses, apartments and commercial property in Ongata Rongai and its environs:
                    Ngong, Kiserian, Langata and Kitengela.
                </p>

                {{-- Search form --}}
                <form action="{{ route('frontend.properties') }}" method="GET"
                    class="w-full max-w-3xl bg-white rounded-[11px] shadow-xl p-3 flex flex-col sm:flex-row gap-2 mb-6">

                    <select name="type"
                        class="flex-1 text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                        <option value="">Sale or Rent</option>
                        <option value="sale">For Sale</option>
                        <option value="rent">For Rent</option>
                    </select>

                    <select name="category"
                        class="flex-1 text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                        <option value="">Property Type</option>
                        @foreach ($categories as $category)
                            <option value="{{ $category->slug }}">{{ $category->name }}</option>
                        @endforeach
                    </select>

                    <select name="town"
                        class="flex-1 text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                        <option value="">Any Location</option>
                        @foreach ($priorityTowns as $town)
                            <option value="{{ $town->slug }}">{{ $town->name }}</option>
                        @endforeach
                    </select>

                    <button type="submit"
                        class="bg-primary text-white text-sm font-semibold px-6 py-2.5 rounded-lg hover:opacity-90 transition flex-shrink-0">
                        <i class="fas fa-search mr-1.5"></i> Search
                    </button>
                </form>

                {{-- For sale / for rent quick stats --}}
                {{-- <div class="grid grid-cols-2 gap-3 w-full max-w-md">
                    <a href="{{ route('frontend.for-sale') }}"
                        class="bg-white/10 border border-white/25 backdrop-blur rounded-xl px-4 py-3 text-center hover:bg-white/20 transition">
                        <p class="text-xl font-bold text-white mb-0.5">{{ number_format($forSaleCount) }}+</p>
                        <p class="text-xs font-medium text-white/85">Properties for Sale</p>
                    </a>
                    <a href="{{ route('frontend.for-rent') }}"
                        class="bg-white/10 border border-white/25 backdrop-blur rounded-xl px-4 py-3 text-center hover:bg-white/20 transition">
                        <p class="text-xl font-bold text-white mb-0.5">{{ number_format($forRentCount) }}+</p>
                        <p class="text-xs font-medium text-white/85">Properties for Rent</p>
                    </a>
                </div> --}}
            </div>
        </section>

        <div class="max-w-7xl mx-auto px-4 pt-10">

            {{-- ---------------
            -- Featured listings
            -- --------------- --}}
            @include('frontend.partials.property-rail', [
                'properties' => $featured,
                'title' => 'Featured Listings',
                'viewAllRoute' => route('frontend.properties'),
            ])

            {{-- ---------------
            -- Browse by property type
            -- --------------- --}}
            @if ($categories->isNotEmpty())
                <section class="mb-14">
                    <h2 class="text-xl md:text-2xl font-bold text-text mb-5">Browse by Property Type</h2>
                    <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
                        @foreach ($categories as $category)
                            <a href="{{ route('frontend.property-categories.show', $category->slug) }}"
                                class="bg-white border border-border rounded-[11px] p-4 flex items-center gap-3 hover:border-primary hover:shadow-md transition">
                                <span
                                    class="w-10 h-10 rounded-lg bg-primary/10 text-primary flex items-center justify-center flex-shrink-0">
                                    <i class="{{ $category->icon ?: 'fas fa-house' }}"></i>
                                </span>
                                <span>
                                    <span class="block text-sm font-semibold text-text">{{ $category->name }}</span>
                                    <span class="block text-xs text-muted">{{ $category->properties_count }}+
                                        listings</span>
                                </span>
                            </a>
                        @endforeach
                    </div>
                </section>
            @endif

            {{-- ---------------
            -- Properties for sale
            -- --------------- --}}
            @include('frontend.partials.property-rail', [
                'properties' => $forSale,
                'title' => 'Properties for Sale',
                'viewAllRoute' => route('frontend.for-sale'),
            ])

            {{-- ---------------
            -- Popular locations - Ongata Rongai and environs first
            -- --------------- --}}
            @if ($priorityTowns->isNotEmpty())
                <section class="mb-14">
                    <h2 class="text-xl md:text-2xl font-bold text-text mb-2">Popular Locations</h2>
                    <p class="text-sm text-muted mb-5 max-w-2xl">
                        Ongata Rongai is our primary market, with further listings across Ngong, Kiserian, Langata and
                        Kitengela.
                    </p>
                    <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-4">
                        @foreach ($priorityTowns as $town)
                            <a href="{{ route('frontend.locations.show', $town->slug) }}"
                                class="bg-white border border-border rounded-[11px] p-4 text-center hover:border-primary hover:shadow-md transition">
                                <i class="fas fa-location-dot text-primary mb-2"></i>
                                <p class="text-sm font-semibold text-text">{{ $town->name }}</p>
                                <p class="text-xs text-muted">{{ $town->active_property_count }}+ listings</p>
                            </a>
                        @endforeach
                    </div>
                </section>
            @endif

            {{-- ---------------
            -- Recently listed
            -- --------------- --}}
            @include('frontend.partials.property-rail', [
                'properties' => $recent,
                'title' => 'Recently Listed',
                'viewAllRoute' => route('frontend.properties'),
            ])

            {{-- ---------------
            -- About Linsi Properties
            -- --------------- --}}
            <section class="mb-14">
                <div class="bg-white border border-border rounded-[11px] p-6 md:p-8">
                    <h2 class="text-xl md:text-2xl font-bold text-text mb-4">About Linsi Properties</h2>
                    <div class="text-sm text-gray-600 leading-relaxed space-y-3 max-w-3xl">
                        <p>
                            Linsi Properties is a property listing agency based in Ongata Rongai, helping buyers,
                            tenants and landlords navigate the fast-growing Kajiado County market. If you are
                            searching for a plot, a house, an apartment or commercial space in Ongata Rongai, we
                            list verified properties directly from agents who know the area, so you can compare
                            options without visiting a dozen different sites.
                        </p>
                        <p>
                            Ongata Rongai has become one of the most active property markets on the outskirts of
                            Nairobi, with land, gated apartments and family homes available at a range of budgets.
                            Our listings cover Ongata Rongai itself along with the neighbouring towns of Ngong,
                            Kiserian, Langata and Kitengela, so you can widen your search without leaving the
                            platform.
                        </p>
                        <p>
                            Every listing shows the asking price, size, location and photos upfront, and you can
                            send a message, schedule a viewing, or call us directly from the property page. To
                            learn more about how we work, visit our
                            <a href="{{ route('frontend.about') }}" class="text-primary font-semibold">about page</a>,
                            read our <a href="{{ route('frontend.faq') }}" class="text-primary font-semibold">frequently
                                asked questions</a>,
                            or <a href="{{ route('frontend.contact') }}" class="text-primary font-semibold">get in
                                touch</a> with our team.
                        </p>
                    </div>
                </div>
            </section>

            {{-- ---------------
            -- Blog teaser
            -- --------------- --}}
            @if ($latestPosts->isNotEmpty())
                <section class="mb-14">
                    <div class="flex items-center justify-between mb-5">
                        <h2 class="text-xl md:text-2xl font-bold text-text">From the Blog</h2>
                        <a href="{{ route('frontend.blog') }}"
                            class="text-sm font-semibold text-primary hover:opacity-80 transition">View All</a>
                    </div>
                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                        @foreach ($latestPosts as $post)
                            <a href="{{ route('frontend.blog.show', $post->slug) }}"
                                class="block bg-white border border-border rounded-[11px] overflow-hidden hover:shadow-lg transition-shadow">
                                <div class="aspect-[16/10] bg-white overflow-hidden">
                                    @if ($post->thumbnail)
                                        <img src="{{ asset('uploads/blog/' . $post->thumbnail) }}"
                                            alt="{{ $post->title }}" class="w-full h-full object-cover">
                                    @endif
                                </div>
                                <div class="p-4">
                                    <p class="text-xs text-muted mb-1">{{ $post->category?->name }}</p>
                                    <p class="text-sm font-semibold text-text line-clamp-2">{{ $post->title }}</p>
                                </div>
                            </a>
                        @endforeach
                    </div>
                </section>
            @endif

        </div>

    </div>

@endsection
