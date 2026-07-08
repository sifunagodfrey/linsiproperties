{{-- -------------------
     Locations Index
     Lists every town with active listings, Ongata Rongai and its
     environs first since that is the primary market.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', 'Property Locations - Ongata Rongai and Environs - Linsi Properties')
@section('meta_description', 'Browse property for sale and rent by location: Ongata Rongai, Ngong, Kiserian, Langata, Kitengela and more.')

@section('content')

    <div style="background-color: #F9FAFB;">
    <div class="max-w-7xl mx-auto px-4 py-10">

        <h1 class="text-2xl font-bold text-text mb-2">Property Locations</h1>
        <p class="text-sm text-muted mb-8 max-w-2xl">
            Ongata Rongai is our primary market. We also list property across Ngong, Kiserian, Langata,
            Kitengela and other towns in Kajiado County and beyond.
        </p>

        <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
            @foreach ($towns as $town)
                <a href="{{ route('frontend.locations.show', $town->slug) }}"
                    class="bg-white border border-border rounded-[11px] p-5 hover:shadow-lg hover:border-primary transition">
                    <span class="w-10 h-10 rounded-lg bg-primary/10 text-primary flex items-center justify-center mb-3">
                        <i class="fas fa-location-dot"></i>
                    </span>
                    <p class="text-sm font-bold text-text mb-1">{{ $town->name }}</p>
                    <p class="text-xs text-muted">{{ $town->county?->name }}</p>
                </a>
            @endforeach
        </div>

    </div>
    </div>

@endsection
