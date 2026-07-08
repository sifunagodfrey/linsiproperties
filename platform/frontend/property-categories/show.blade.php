{{-- -------------------
     Property Category Landing Page
     Written to directly answer "where can I find [category] for
     sale or rent in Ongata Rongai" before listing the matching
     properties.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', $category->name . ' for Sale and Rent in Ongata Rongai - Linsi Properties')
@section('meta_description', 'Browse ' . strtolower($category->name) . ' for sale and rent in Ongata Rongai and its environs, listed and verified by Linsi Properties.')

@section('content')

    <div class="bg-gray-50 border-b border-border">
        <div class="max-w-7xl mx-auto px-4 py-2.5 text-xs text-gray-500 flex items-center gap-2">
            <a href="{{ route('frontend.home') }}" class="hover:text-primary transition">Home</a>
            <i class="fas fa-chevron-right text-gray-300 text-[10px]"></i>
            <a href="{{ route('frontend.property-categories') }}" class="hover:text-primary transition">Property Types</a>
            <i class="fas fa-chevron-right text-gray-300 text-[10px]"></i>
            <span class="text-gray-800 font-medium">{{ $category->name }}</span>
        </div>
    </div>

    <div style="background-color: #F9FAFB;">
    <div class="max-w-7xl mx-auto px-4 py-6">

        <h1 class="text-xl md:text-2xl font-bold text-text mb-2">{{ $category->name }} for Sale and Rent in Ongata Rongai</h1>
        <p class="text-sm text-gray-600 max-w-2xl mb-6">
            Linsi Properties currently lists {{ $properties->total() }} {{ strtolower($category->name) }}
            {{ $properties->total() === 1 ? 'listing' : 'listings' }} for sale and rent in Ongata Rongai and its
            environs, including Ngong, Kiserian, Langata and Kitengela.
            @if ($category->description) {{ $category->description }} @endif
        </p>

        @if ($subcategories->isNotEmpty())
            <div class="flex flex-wrap gap-2 mb-8">
                @foreach ($subcategories as $sub)
                    <a href="{{ route('frontend.properties', ['category' => $category->slug, 'subcategory' => $sub->slug]) }}"
                        class="text-xs px-3 py-1.5 rounded-full border border-border text-gray-600 hover:border-primary hover:text-primary transition">
                        {{ $sub->name }} ({{ $sub->properties_count }})
                    </a>
                @endforeach
            </div>
        @endif

        <div class="grid grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 gap-2.5 md:gap-4">
            @forelse ($properties as $property)
                @include('frontend.partials.property-card', ['property' => $property])
            @empty
                <div class="col-span-full text-center py-16">
                    <p class="text-sm font-semibold text-text mb-1">No {{ strtolower($category->name) }} listings yet</p>
                    <p class="text-xs text-muted">Check back soon, or browse all <a href="{{ route('frontend.properties') }}" class="text-primary font-semibold">properties</a>.</p>
                </div>
            @endforelse
        </div>

        @if ($properties->hasPages())
            <div class="mt-8">{{ $properties->links() }}</div>
        @endif

    </div>
    </div>

@endsection
