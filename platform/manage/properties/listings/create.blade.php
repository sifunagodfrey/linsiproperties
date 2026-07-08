{{-- -------------------
     Admin Properties - Create
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Add Property - Linsi Properties Admin')

@section('content')

    <div class="mb-6 flex items-center justify-between">
        <div>
            <a href="{{ route('manage.properties.listings.index') }}" class="text-xs text-muted hover:text-primary"><i class="fa-solid fa-arrow-left mr-1"></i> Back to Properties</a>
            <h1 class="text-2xl font-semibold text-black mt-1">Add Property</h1>
        </div>
    </div>

    @include('manage.partials.alerts')

    <form method="POST" action="{{ route('manage.properties.listings.store') }}" enctype="multipart/form-data">
        @csrf
        @include('manage.properties.listings._form', ['property' => null])

        <div class="mt-6 flex items-center gap-3">
            <button type="submit" class="rounded-2xl bg-primary px-6 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Save Property</button>
            <a href="{{ route('manage.properties.listings.index') }}" class="text-sm text-muted hover:text-black">Cancel</a>
        </div>
    </form>

@endsection
