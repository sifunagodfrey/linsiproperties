{{-- -------------------
     Location Landing Page
     The primary AEO target page: written to directly answer
     "where can I find property for sale or rent in Ongata Rongai"
     and equivalent questions for each town, before listing matching
     properties.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', 'Property for Sale and Rent in ' . $town->name . ' - Linsi Properties')
@section('meta_description', 'Find land, houses, apartments and commercial property for sale and rent in ' . $town->name . '. ' . $forSaleCount . ' for sale and ' . $forRentCount . ' for rent, listed by Linsi Properties.')

@push('structured_data')
<script type="application/ld+json">{!! json_encode([
    '@context' => 'https://schema.org',
    '@type'    => 'FAQPage',
    'mainEntity' => [
        [
            '@type' => 'Question',
            'name'  => 'Where can I find property for sale in ' . $town->name . '?',
            'acceptedAnswer' => [
                '@type' => 'Answer',
                'text'  => 'Linsi Properties currently lists ' . $forSaleCount . ' properties for sale in ' . $town->name . ', including land, houses and apartments. Browse the listings on this page or contact an agent directly.',
            ],
        ],
        [
            '@type' => 'Question',
            'name'  => 'Is there property for rent in ' . $town->name . '?',
            'acceptedAnswer' => [
                '@type' => 'Answer',
                'text'  => 'Yes, Linsi Properties lists ' . $forRentCount . ' properties for rent in ' . $town->name . ' at any given time, updated as new listings are added.',
            ],
        ],
    ],
], JSON_UNESCAPED_SLASHES) !!}</script>
@endpush

@section('content')

    <div class="bg-gray-50 border-b border-border">
        <div class="max-w-7xl mx-auto px-4 py-2.5 text-xs text-gray-500 flex items-center gap-2">
            <a href="{{ route('frontend.home') }}" class="hover:text-primary transition">Home</a>
            <i class="fas fa-chevron-right text-gray-300 text-[10px]"></i>
            <a href="{{ route('frontend.locations') }}" class="hover:text-primary transition">Locations</a>
            <i class="fas fa-chevron-right text-gray-300 text-[10px]"></i>
            <span class="text-gray-800 font-medium">{{ $town->name }}</span>
        </div>
    </div>

    <div style="background-color: #F9FAFB;">
    <div class="max-w-7xl mx-auto px-4 py-6">

        <h1 class="text-xl md:text-2xl font-bold text-text mb-2">Property for Sale and Rent in {{ $town->name }}</h1>

        {{-- Direct answer block --}}
        <div class="bg-white border border-border rounded-[11px] p-5 mb-6">
            <p class="text-sm text-gray-600 leading-relaxed">
                Linsi Properties currently lists <strong>{{ $forSaleCount }}</strong> properties for sale and
                <strong>{{ $forRentCount }}</strong> properties for rent in {{ $town->name }}, {{ $town->county?->name }}
                County. Listings include land, houses, apartments and commercial space.
                @if (in_array($town->slug, ['ongata-rongai', 'ngong', 'kiserian', 'langata', 'kitengela']))
                    {{ $town->name }} is one of our primary markets, alongside Ongata Rongai and its other
                    neighbouring towns.
                @endif
            </p>
        </div>

        <div class="grid grid-cols-2 gap-4 mb-8 max-w-md">
            <a href="{{ route('frontend.properties', ['town' => $town->slug, 'type' => 'sale']) }}" class="bg-white border border-border rounded-[11px] p-4 text-center hover:border-primary transition">
                <p class="text-xl font-bold text-primary">{{ $forSaleCount }}</p>
                <p class="text-xs font-semibold text-text">For Sale</p>
            </a>
            <a href="{{ route('frontend.properties', ['town' => $town->slug, 'type' => 'rent']) }}" class="bg-white border border-border rounded-[11px] p-4 text-center hover:border-primary transition">
                <p class="text-xl font-bold text-primary">{{ $forRentCount }}</p>
                <p class="text-xs font-semibold text-text">For Rent</p>
            </a>
        </div>

        <div class="grid grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 gap-2.5 md:gap-4">
            @forelse ($properties as $property)
                @include('frontend.partials.property-card', ['property' => $property])
            @empty
                <div class="col-span-full text-center py-16">
                    <p class="text-sm font-semibold text-text mb-1">No listings in {{ $town->name }} just yet</p>
                    <p class="text-xs text-muted">Browse all <a href="{{ route('frontend.properties') }}" class="text-primary font-semibold">properties</a> instead.</p>
                </div>
            @endforelse
        </div>

        @if ($properties->hasPages())
            <div class="mt-8">{{ $properties->links() }}</div>
        @endif

        @if ($nearbyTowns->isNotEmpty())
            <section class="mt-12">
                <h2 class="text-lg font-bold text-text mb-4">Nearby Locations</h2>
                <div class="flex flex-wrap gap-2">
                    @foreach ($nearbyTowns as $nearby)
                        <a href="{{ route('frontend.locations.show', $nearby->slug) }}"
                            class="text-xs px-3 py-1.5 rounded-full border border-border text-gray-600 hover:border-primary hover:text-primary transition">
                            {{ $nearby->name }}
                        </a>
                    @endforeach
                </div>
            </section>
        @endif

    </div>
    </div>

@endsection
