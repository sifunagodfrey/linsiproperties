{{-- -------------------
     Property Types Index
     Lists every property category: Land, Apartment, House,
     Townhouse, Commercial, Warehouse and Project.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', 'Property Types in Ongata Rongai - Linsi Properties')
@section('meta_description', 'Browse land, apartments, houses, townhouses, commercial space and warehouses for sale and rent in Ongata Rongai and its environs.')

@section('content')

    <div style="background-color: #F9FAFB;">
    <div class="max-w-7xl mx-auto px-4 py-10">

        <h1 class="text-2xl font-bold text-text mb-2">Property Types</h1>
        <p class="text-sm text-muted mb-8 max-w-2xl">
            Linsi Properties lists every type of property for sale and rent in Ongata Rongai and its environs.
            Choose a category below to see available listings.
        </p>

        <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-4 gap-4">
            @foreach ($categories as $category)
                <a href="{{ route('frontend.property-categories.show', $category->slug) }}"
                    class="bg-white border border-border rounded-[11px] p-5 hover:shadow-lg hover:border-primary transition">
                    <span class="w-12 h-12 rounded-xl bg-primary/10 text-primary flex items-center justify-center mb-3">
                        <i class="{{ $category->icon ?: 'fas fa-house' }} text-lg"></i>
                    </span>
                    <p class="text-sm font-bold text-text mb-1">{{ $category->name }}</p>
                    <p class="text-xs text-muted">{{ $category->properties_count }}+ listings</p>
                </a>
            @endforeach
        </div>

    </div>
    </div>

@endsection
