{{-- -------------------
     Agent Profile Page
------------------- --}}
@extends('frontend.layouts.app')

@section('title', $agent->display_name . ' - Linsi Properties Agent')
@section('meta_description', $agent->display_name . ' is a property agent at Linsi Properties, listing property for sale and rent in Ongata Rongai and its environs.')
@section('og_image', $agent->photo_url)

@section('content')

    <div style="background-color: #F9FAFB;">
    <div class="max-w-7xl mx-auto px-4 py-10">

        <div class="bg-white border border-border rounded-[11px] p-6 mb-8 flex flex-col sm:flex-row items-center sm:items-start gap-5">
            <img src="{{ $agent->photo_url }}" alt="{{ $agent->display_name }}" class="w-24 h-24 rounded-full object-cover flex-shrink-0">
            <div class="text-center sm:text-left">
                <h1 class="text-xl font-bold text-text mb-1">{{ $agent->display_name }}</h1>
                @if ($agent->years_experience)
                    <p class="text-xs text-muted mb-2">{{ $agent->years_experience }} years of experience</p>
                @endif
                @if ($agent->bio)
                    <p class="text-sm text-gray-600 max-w-xl">{{ $agent->bio }}</p>
                @endif

                <div class="flex flex-wrap items-center justify-center sm:justify-start gap-3 mt-4">
                    @if ($agent->phone_public)
                        <a href="tel:{{ $agent->phone_public }}" class="text-xs font-semibold px-3 py-1.5 rounded-full border border-border hover:border-primary hover:text-primary transition">
                            <i class="fas fa-phone-alt mr-1"></i> {{ $agent->phone_public }}
                        </a>
                    @endif
                    @if ($agent->whatsapp_url)
                        <a href="{{ $agent->whatsapp_url }}" target="_blank" rel="noopener" class="text-xs font-semibold px-3 py-1.5 rounded-full border border-border hover:border-primary hover:text-primary transition">
                            <i class="fab fa-whatsapp mr-1"></i> WhatsApp
                        </a>
                    @endif
                    @if ($agent->email_public)
                        <a href="mailto:{{ $agent->email_public }}" class="text-xs font-semibold px-3 py-1.5 rounded-full border border-border hover:border-primary hover:text-primary transition">
                            <i class="fas fa-envelope mr-1"></i> Email
                        </a>
                    @endif
                </div>
            </div>
        </div>

        <h2 class="text-lg font-bold text-text mb-5">Active Listings</h2>
        <div class="grid grid-cols-2 sm:grid-cols-2 lg:grid-cols-3 gap-2.5 md:gap-4">
            @forelse ($properties as $property)
                @include('frontend.partials.property-card', ['property' => $property])
            @empty
                <p class="col-span-full text-sm text-muted">No active listings from this agent right now.</p>
            @endforelse
        </div>

        @if ($properties->hasPages())
            <div class="mt-8">{{ $properties->links() }}</div>
        @endif

    </div>
    </div>

@endsection
