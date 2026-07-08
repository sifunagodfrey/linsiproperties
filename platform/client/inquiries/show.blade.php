{{-- -------------------
     Single Inquiry Thread
------------------- --}}
@extends('client.layouts.app')

@section('title', 'Inquiry - ' . ($inquiry->property?->title ?? 'Linsi Properties'))

@section('content')

    <a href="{{ route('client.inquiries.index') }}" class="inline-flex items-center gap-1.5 text-sm text-gray-500 hover:text-gray-900 transition mb-4">
        <i class="fas fa-arrow-left text-xs"></i> Back to My Inquiries
    </a>

    <div class="bg-white border border-gray-200 rounded-2xl p-5 mb-6">
        <p class="text-xs text-gray-400 mb-1">Property</p>
        <a href="{{ route('frontend.properties.show', $inquiry->property?->slug) }}" class="text-sm font-semibold text-primary">
            {{ $inquiry->property?->title }}
        </a>
        <p class="text-xs text-gray-400 mt-3 mb-1">Your message</p>
        <p class="text-sm text-gray-700">{{ $inquiry->message ?: 'No message provided.' }}</p>
        <p class="text-xs text-gray-400 mt-3">Sent {{ $inquiry->created_at->format('d M Y, h:i A') }}</p>
    </div>

    <h2 class="text-sm font-bold text-gray-900 mb-3">Replies</h2>

    <div class="space-y-3">
        @forelse ($inquiry->replies as $reply)
            <div class="bg-white border border-gray-200 rounded-2xl p-4">
                <p class="text-sm text-gray-700">{{ $reply->message }}</p>
                <p class="text-xs text-gray-400 mt-2">{{ $reply->sender?->name }} - {{ $reply->created_at->format('d M Y, h:i A') }}</p>
            </div>
        @empty
            <p class="text-sm text-gray-400">No replies yet. An agent will respond shortly.</p>
        @endforelse
    </div>

@endsection
