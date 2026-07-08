{{-- -------------------
     My Account Dashboard
------------------- --}}
@extends('client.layouts.app')

@section('title', 'My Account - Linsi Properties')

@section('content')

    <div class="grid grid-cols-2 gap-4 mb-8 max-w-md">
        <div class="bg-white border border-gray-200 rounded-2xl p-4 text-center">
            <p class="text-xl font-bold text-primary">{{ $inquiryCount }}</p>
            <p class="text-xs text-gray-500">Inquiries Sent</p>
        </div>
        <div class="bg-white border border-gray-200 rounded-2xl p-4 text-center">
            <p class="text-xl font-bold text-primary">{{ $bookingCount }}</p>
            <p class="text-xs text-gray-500">Visit Bookings</p>
        </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">

        <div class="bg-white border border-gray-200 rounded-2xl p-5">
            <div class="flex items-center justify-between mb-4">
                <h2 class="text-sm font-bold text-gray-900">Recent Inquiries</h2>
                <a href="{{ route('client.inquiries.index') }}" class="text-xs font-semibold text-primary">View all</a>
            </div>
            @forelse ($recentInquiries as $inquiry)
                <a href="{{ route('client.inquiries.show', $inquiry->id) }}" class="block py-2.5 border-b border-gray-100 last:border-0">
                    <p class="text-sm font-medium text-gray-800 truncate">{{ $inquiry->property?->title }}</p>
                    <p class="text-xs text-gray-400">{{ $inquiry->created_at->diffForHumans() }} - {{ ucfirst($inquiry->status) }}</p>
                </a>
            @empty
                <p class="text-sm text-gray-400 py-4">You have not sent any inquiries yet.</p>
            @endforelse
        </div>

        <div class="bg-white border border-gray-200 rounded-2xl p-5">
            <div class="flex items-center justify-between mb-4">
                <h2 class="text-sm font-bold text-gray-900">Recent Visit Bookings</h2>
                <a href="{{ route('client.visit-bookings.index') }}" class="text-xs font-semibold text-primary">View all</a>
            </div>
            @forelse ($recentBookings as $booking)
                <div class="py-2.5 border-b border-gray-100 last:border-0">
                    <p class="text-sm font-medium text-gray-800 truncate">{{ $booking->property?->title }}</p>
                    <p class="text-xs text-gray-400">{{ \Carbon\Carbon::parse($booking->visit_date)->format('d M Y') }} - {{ $booking->status_label }}</p>
                </div>
            @empty
                <p class="text-sm text-gray-400 py-4">You have not requested any visits yet.</p>
            @endforelse
        </div>

    </div>

@endsection
