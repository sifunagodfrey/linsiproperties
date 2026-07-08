{{-- -------------------
     My Inquiries
------------------- --}}
@extends('client.layouts.app')

@section('title', 'My Inquiries - Linsi Properties')

@section('content')

    <div class="bg-white border border-gray-200 rounded-2xl overflow-hidden">
        @forelse ($inquiries as $inquiry)
            <a href="{{ route('client.inquiries.show', $inquiry->id) }}"
                class="flex items-center justify-between gap-3 px-5 py-4 border-b border-gray-100 last:border-0 hover:bg-gray-50 transition">
                <div class="min-w-0">
                    <p class="text-sm font-semibold text-gray-800 truncate">{{ $inquiry->property?->title }}</p>
                    <p class="text-xs text-gray-400">{{ $inquiry->created_at->format('d M Y, h:i A') }} - {{ $inquiry->inquiry_type === 'schedule_visit' ? 'Schedule a Visit' : 'General Question' }}</p>
                </div>
                <span class="text-xs font-semibold px-2.5 py-1 rounded-full flex-shrink-0
                    {{ $inquiry->status === 'new' ? 'bg-blue-50 text-blue-600' : ($inquiry->status === 'replied' ? 'bg-green-50 text-green-600' : 'bg-gray-100 text-gray-500') }}">
                    {{ ucfirst($inquiry->status) }}
                </span>
            </a>
        @empty
            <div class="px-5 py-10 text-center">
                <p class="text-sm text-gray-500">You have not sent any inquiries yet.</p>
                <a href="{{ route('frontend.properties') }}" class="text-sm font-semibold text-primary mt-2 inline-block">Browse Properties</a>
            </div>
        @endforelse
    </div>

    @if ($inquiries->hasPages())
        <div class="mt-6">{{ $inquiries->links() }}</div>
    @endif

@endsection
