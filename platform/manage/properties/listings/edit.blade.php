{{-- -------------------
     Admin Properties - Edit
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Edit Property - Linsi Properties Admin')

@section('content')

    <div class="mb-6 flex items-center justify-between">
        <div>
            <a href="{{ route('manage.properties.listings.index') }}" class="text-xs text-muted hover:text-primary"><i class="fa-solid fa-arrow-left mr-1"></i> Back to Properties</a>
            <h1 class="text-2xl font-semibold text-black mt-1">Edit Property</h1>
        </div>
        <a href="{{ route('frontend.properties.show', $property->slug) }}" target="_blank"
            class="text-sm text-primary hover:opacity-80"><i class="fa-solid fa-arrow-up-right-from-square mr-1"></i> View on site</a>
    </div>

    @include('manage.partials.alerts')

    <form method="POST" action="{{ route('manage.properties.listings.update', $property->id) }}" enctype="multipart/form-data">
        @csrf
        @method('PUT')
        @include('manage.properties.listings._form', ['property' => $property])

        <div class="mt-6 flex items-center gap-3">
            <button type="submit" class="rounded-2xl bg-primary px-6 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Save Changes</button>
            <a href="{{ route('manage.properties.listings.index') }}" class="text-sm text-muted hover:text-black">Cancel</a>
        </div>
    </form>

    {{-- ---------------
    -- Hidden per-image forms for set-cover and delete actions,
    -- kept outside the main form so they post independently.
    -- --------------- --}}
    @foreach ($property->images as $image)
        <form id="cover-{{ $image->id }}" method="POST" action="{{ route('manage.properties.listings.images.cover', [$property->id, $image->id]) }}" class="hidden">
            @csrf
        </form>
        <form id="del-{{ $image->id }}" method="POST" action="{{ route('manage.properties.listings.images.delete', [$property->id, $image->id]) }}" class="hidden">
            @csrf
            @method('DELETE')
        </form>
    @endforeach

@endsection
