{{-- -------------------
     Admin Content - Edit Page
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Edit Page - Linsi Properties Admin')

@section('content')

    {{-- ---------------
    -- Breadcrumb & Page Header
    -- --------------- --}}
    <div class="mb-6">
        <nav class="text-sm text-muted mb-4" aria-label="Breadcrumb">
            <ol class="inline-flex items-center gap-2">
                <li><a href="{{ route('manage.dashboard.index') }}" class="hover:text-primary">Dashboard</a></li>
                <li>/</li>
                <li><a href="{{ route('manage.content.pages.index') }}" class="hover:text-primary">Site Pages</a></li>
                <li>/</li>
                <li class="text-black font-semibold">{{ $page->title }}</li>
            </ol>
        </nav>

        <div class="flex items-center gap-3">
            <a href="{{ route('manage.content.pages.index') }}"
                class="inline-flex items-center gap-1.5 text-sm font-medium text-muted hover:text-black transition">
                <i class="fa-solid fa-arrow-left text-xs"></i>
                Back
            </a>
            <div>
                <h1 class="text-2xl font-semibold text-black">Edit Page</h1>
                <p class="text-sm text-muted">Update the content shown at /pages/{{ $page->slug }}</p>
            </div>
        </div>
    </div>

    @include('manage.content.pages.partials.form', [
        'action' => route('manage.content.pages.update', $page->id),
        'method' => 'PUT',
        'page'   => $page,
    ])

@endsection
