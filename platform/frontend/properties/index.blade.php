{{-- -------------------
     Properties Listing Page
     Full filterable list of every active property: sale or rent,
     property type, location, bedrooms and price.
------------------- --}}
@extends('frontend.layouts.app')

@php
    $pageTitle = match (true) {
        request()->routeIs('frontend.for-sale') => 'Property for Sale in Ongata Rongai and Environs',
        request()->routeIs('frontend.for-rent') => 'Property for Rent in Ongata Rongai and Environs',
        default => 'Properties for Sale and Rent in Ongata Rongai',
    };
@endphp

@section('title', $pageTitle . ' - Linsi Properties')
@section('meta_description', 'Browse ' . strtolower($pageTitle) . ', including land, houses, apartments and commercial
    property, listed by Linsi Properties.')

@section('content')

    <div class="bg-gray-50 border-b border-border">
        <div class="max-w-7xl mx-auto px-4 py-2.5 text-xs text-gray-500 flex items-center gap-2">
            <a href="{{ route('frontend.home') }}" class="hover:text-primary transition">Home</a>
            <i class="fas fa-chevron-right text-gray-300 text-[10px]"></i>
            <span class="text-gray-800 font-medium">Properties</span>
        </div>
    </div>

    <div style="background-color: #F9FAFB;">
        <div class="max-w-7xl mx-auto px-4 py-6">

            <h1 class="text-xl md:text-2xl font-bold text-text mb-1">{{ $pageTitle }}</h1>
            <p class="text-sm text-muted mb-6">{{ $properties->total() }} listings found</p>

            {{-- Search + Sort --}}
            <form method="GET" class="flex flex-wrap items-center gap-3 mb-6">
                @foreach (request()->except(['q', 'sort', 'page']) as $key => $value)
                    <input type="hidden" name="{{ $key }}" value="{{ $value }}">
                @endforeach

                <div
                    class="flex-1 min-w-[200px] flex items-center bg-white border border-border rounded-full overflow-hidden shadow-sm">
                    <input type="text" name="q" value="{{ request('q') }}" placeholder="Search properties..."
                        class="flex-1 px-4 py-2.5 text-sm text-gray-800 outline-none bg-transparent border-0">
                </div>

                <select name="sort" onchange="this.form.submit()"
                    class="text-xs border border-border rounded-full px-4 py-2.5 text-gray-600 outline-none bg-white shadow-sm focus:border-primary">
                    <option value="latest" {{ request('sort', 'latest') === 'latest' ? 'selected' : '' }}>Newest First
                    </option>
                    <option value="price_asc" {{ request('sort') === 'price_asc' ? 'selected' : '' }}>Price: Low to High
                    </option>
                    <option value="price_desc" {{ request('sort') === 'price_desc' ? 'selected' : '' }}>Price: High to Low
                    </option>
                </select>

                <button type="submit"
                    class="bg-primary text-white text-xs font-semibold px-5 py-2.5 rounded-full hover:opacity-90 transition shadow-sm">
                    Search
                </button>
            </form>

            <div class="flex flex-col lg:flex-row gap-6">

                {{-- Filters sidebar --}}
                <div class="lg:w-64 flex-shrink-0 space-y-4">

                    <div class="bg-white border border-border rounded-[11px] p-4">
                        <h4 class="text-xs font-bold text-text uppercase tracking-wide mb-3">Listing Type</h4>
                        <div class="flex flex-col gap-1.5">
                            <a href="{{ route('frontend.properties', array_merge(request()->except(['type', 'page']))) }}"
                                class="text-xs px-3 py-1.5 rounded-full border {{ !request('type') ? 'bg-primary text-white border-primary' : 'border-border text-gray-600 hover:border-primary hover:text-primary' }}">All</a>
                            <a href="{{ route('frontend.properties', array_merge(request()->except(['type', 'page']), ['type' => 'sale'])) }}"
                                class="text-xs px-3 py-1.5 rounded-full border {{ request('type') === 'sale' ? 'bg-primary text-white border-primary' : 'border-border text-gray-600 hover:border-primary hover:text-primary' }}">For
                                Sale</a>
                            <a href="{{ route('frontend.properties', array_merge(request()->except(['type', 'page']), ['type' => 'rent'])) }}"
                                class="text-xs px-3 py-1.5 rounded-full border {{ request('type') === 'rent' ? 'bg-primary text-white border-primary' : 'border-border text-gray-600 hover:border-primary hover:text-primary' }}">For
                                Rent</a>
                        </div>
                    </div>

                    <div class="bg-white border border-border rounded-[11px] p-4">
                        <h4 class="text-xs font-bold text-text uppercase tracking-wide mb-3">Property Type</h4>
                        <div class="flex flex-wrap gap-1.5">
                            @foreach ($categories as $category)
                                @php $isActive = request('category') === $category->slug; @endphp
                                <a href="{{ $isActive ? route('frontend.properties', request()->except(['category', 'page'])) : route('frontend.properties', array_merge(request()->except(['category', 'page']), ['category' => $category->slug])) }}"
                                    class="text-xs px-3 py-1.5 rounded-full border {{ $isActive ? 'bg-primary text-white border-primary' : 'border-border text-gray-600 hover:border-primary hover:text-primary' }}">
                                    {{ $category->name }}
                                </a>
                            @endforeach
                        </div>
                    </div>

                    <div class="bg-white border border-border rounded-[11px] p-4">
                        <h4 class="text-xs font-bold text-text uppercase tracking-wide mb-3">Location</h4>
                        <div class="flex flex-wrap gap-1.5">
                            @foreach ($towns as $town)
                                @php $isActive = request('town') === $town->slug; @endphp
                                <a href="{{ $isActive ? route('frontend.properties', request()->except(['town', 'page'])) : route('frontend.properties', array_merge(request()->except(['town', 'page']), ['town' => $town->slug])) }}"
                                    class="text-xs px-3 py-1.5 rounded-full border {{ $isActive ? 'bg-primary text-white border-primary' : 'border-border text-gray-600 hover:border-primary hover:text-primary' }}">
                                    {{ $town->name }}
                                </a>
                            @endforeach
                        </div>
                    </div>

                    <form method="GET">
                        @foreach (request()->except(['min_price', 'max_price', 'bedrooms', 'page']) as $key => $value)
                            <input type="hidden" name="{{ $key }}" value="{{ $value }}">
                        @endforeach
                        <div class="bg-white border border-border rounded-[11px] p-4">
                            <h4 class="text-xs font-bold text-text uppercase tracking-wide mb-3">Price (KES)</h4>
                            <div class="flex items-center gap-2 mb-3">
                                <input type="number" name="min_price" placeholder="Min" value="{{ request('min_price') }}"
                                    class="w-full text-xs border border-border rounded-lg px-2 py-1.5 outline-none focus:border-primary">
                                <span class="text-muted text-xs">-</span>
                                <input type="number" name="max_price" placeholder="Max" value="{{ request('max_price') }}"
                                    class="w-full text-xs border border-border rounded-lg px-2 py-1.5 outline-none focus:border-primary">
                            </div>
                            <h4 class="text-xs font-bold text-text uppercase tracking-wide mb-2">Bedrooms</h4>
                            <select name="bedrooms"
                                class="w-full text-xs border border-border rounded-lg px-2 py-1.5 mb-3 outline-none focus:border-primary">
                                <option value="">Any</option>
                                @foreach ([1, 2, 3, 4, 5] as $n)
                                    <option value="{{ $n }}"
                                        {{ (int) request('bedrooms') === $n ? 'selected' : '' }}>{{ $n }}+
                                    </option>
                                @endforeach
                            </select>
                            <button type="submit"
                                class="w-full text-xs font-bold bg-primary text-white rounded-lg py-2 hover:opacity-90 transition">Apply
                                Filters</button>
                        </div>
                    </form>
                </div>

                {{-- Results grid --}}
                <div class="flex-1">
                    <div class="grid grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 gap-2.5 md:gap-4">
                        @forelse ($properties as $property)
                            @include('frontend.partials.property-card', ['property' => $property])
                        @empty
                            <div class="col-span-full text-center py-16">
                                <i class="fas fa-house-circle-xmark text-4xl text-gray-200 mb-4 block"></i>
                                <p class="text-sm font-semibold text-text mb-1">No properties found</p>
                                <p class="text-xs text-muted">Try adjusting your filters.</p>
                            </div>
                        @endforelse
                    </div>

                    @if ($properties->hasPages())
                        <div class="mt-8">{{ $properties->links() }}</div>
                    @endif
                </div>
            </div>

        </div>
    </div>

@endsection
