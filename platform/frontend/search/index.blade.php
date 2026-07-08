{{-- -------------------
     Search Results Page
------------------- --}}
@extends('frontend.layouts.app')

@section('title', ($term ? 'Search results for "' . $term . '"' : 'Search') . ' - Linsi Properties')
@section('meta_description', 'Search land, houses, apartments and commercial property for sale and rent in Ongata Rongai and its environs.')

@section('content')

    <div style="background-color: #F9FAFB;">
    <div class="max-w-7xl mx-auto px-4 py-6">

        <form method="GET" class="max-w-xl mb-6 flex items-center bg-white border border-border rounded-full overflow-hidden shadow-sm">
            <input type="text" name="q" value="{{ $term }}" placeholder="Search by location, title or keyword..."
                class="flex-1 px-4 py-2.5 text-sm text-gray-800 outline-none bg-transparent border-0">
            <button type="submit" class="px-5 py-2.5 bg-primary text-white text-sm font-semibold">
                <i class="fas fa-search"></i>
            </button>
        </form>

        <h1 class="text-lg font-bold text-text mb-1">
            @if ($term)
                {{ $properties->total() }} results for "{{ $term }}"
            @else
                All Properties
            @endif
        </h1>

        <div class="grid grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 gap-2.5 md:gap-4 mt-5">
            @forelse ($properties as $property)
                @include('frontend.partials.property-card', ['property' => $property])
            @empty
                <div class="col-span-full text-center py-16">
                    <p class="text-sm font-semibold text-text mb-1">No properties match your search</p>
                    <p class="text-xs text-muted">Try a different keyword, or browse all <a href="{{ route('frontend.properties') }}" class="text-primary font-semibold">properties</a>.</p>
                </div>
            @endforelse
        </div>

        @if ($properties->hasPages())
            <div class="mt-8">{{ $properties->links() }}</div>
        @endif

    </div>
    </div>

@endsection
