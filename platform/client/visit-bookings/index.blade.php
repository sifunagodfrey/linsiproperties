{{-- -------------------
     My Visit Bookings
------------------- --}}
@extends('client.layouts.app')

@section('title', 'My Visit Bookings - Linsi Properties')

@section('content')

    <div class="bg-white border border-gray-200 rounded-2xl overflow-hidden">
        @forelse ($bookings as $booking)
            <div class="flex items-center justify-between gap-3 px-5 py-4 border-b border-gray-100 last:border-0">
                <div class="min-w-0">
                    <a href="{{ route('frontend.properties.show', $booking->property?->slug) }}" class="text-sm font-semibold text-gray-800 hover:text-primary transition truncate block">
                        {{ $booking->property?->title }}
                    </a>
                    <p class="text-xs text-gray-400">
                        {{ \Carbon\Carbon::parse($booking->visit_date)->format('d M Y') }} at {{ \Carbon\Carbon::parse($booking->visit_time)->format('h:i A') }}
                    </p>
                </div>
                <span class="text-xs font-semibold px-2.5 py-1 rounded-full flex-shrink-0
                    {{ $booking->status === 'confirmed' ? 'bg-green-50 text-green-600' : ($booking->status === 'rejected' || $booking->status === 'cancelled' ? 'bg-red-50 text-red-500' : 'bg-amber-50 text-amber-600') }}">
                    {{ $booking->status_label }}
                </span>
            </div>
        @empty
            <div class="px-5 py-10 text-center">
                <p class="text-sm text-gray-500">You have not requested any property visits yet.</p>
                <a href="{{ route('frontend.properties') }}" class="text-sm font-semibold text-primary mt-2 inline-block">Browse Properties</a>
            </div>
        @endforelse
    </div>

    @if ($bookings->hasPages())
        <div class="mt-6">{{ $bookings->links() }}</div>
    @endif

@endsection
