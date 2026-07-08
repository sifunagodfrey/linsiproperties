{{-- -------------------
     Admin Dashboard
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Dashboard - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Dashboard</h1>
        <p class="text-sm text-muted">An overview of your listings and recent activity.</p>
    </div>

    {{-- Stat cards --}}
    <div class="grid grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
        <div class="rounded-[11px] border border-border bg-white p-5">
            <p class="text-xs uppercase tracking-wide text-muted mb-1">Active Listings</p>
            <p class="text-2xl font-bold text-black">{{ $activeProperties }}+</p>
            <p class="text-xs text-muted mt-1">{{ $totalProperties }}+ total</p>
        </div>
        <div class="rounded-[11px] border border-border bg-white p-5">
            <p class="text-xs uppercase tracking-wide text-muted mb-1">For Sale / Rent</p>
            <p class="text-2xl font-bold text-black">{{ $forSale }}+ / {{ $forRent }}+</p>
            <p class="text-xs text-muted mt-1">live listings</p>
        </div>
        <div class="rounded-[11px] border border-border bg-white p-5">
            <p class="text-xs uppercase tracking-wide text-muted mb-1">New Inquiries</p>
            <p class="text-2xl font-bold text-black">{{ $newInquiries }}</p>
            <a href="{{ route('manage.inquiries.index') }}" class="text-xs text-primary mt-1 inline-block">View all</a>
        </div>
        <div class="rounded-[11px] border border-border bg-white p-5">
            <p class="text-xs uppercase tracking-wide text-muted mb-1">Pending Visits</p>
            <p class="text-2xl font-bold text-black">{{ $pendingVisits }}</p>
            <a href="{{ route('manage.bookings.index') }}" class="text-xs text-primary mt-1 inline-block">View all</a>
        </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">

        {{-- Recent inquiries --}}
        <div class="rounded-[11px] border border-border bg-white overflow-hidden">
            <div class="px-5 py-4 border-b border-border flex items-center justify-between">
                <h2 class="text-sm font-semibold text-black">Recent Inquiries</h2>
                <a href="{{ route('manage.inquiries.index') }}" class="text-xs text-primary">View all</a>
            </div>
            <div class="divide-y divide-border">
                @forelse ($recentInquiries as $inquiry)
                    <a href="{{ route('manage.inquiries.show', $inquiry->id) }}" class="flex items-center justify-between gap-3 px-5 py-3 hover:bg-gray-50 transition">
                        <div class="min-w-0">
                            <p class="text-sm font-medium text-black truncate">{{ $inquiry->sender_name }}</p>
                            <p class="text-xs text-muted truncate">{{ $inquiry->property?->title }}</p>
                        </div>
                        <span class="text-xs text-muted flex-shrink-0">{{ $inquiry->created_at->diffForHumans() }}</span>
                    </a>
                @empty
                    <p class="px-5 py-8 text-center text-sm text-muted">No inquiries yet.</p>
                @endforelse
            </div>
        </div>

        {{-- Upcoming visits --}}
        <div class="rounded-[11px] border border-border bg-white overflow-hidden">
            <div class="px-5 py-4 border-b border-border flex items-center justify-between">
                <h2 class="text-sm font-semibold text-black">Upcoming Visits</h2>
                <a href="{{ route('manage.bookings.index') }}" class="text-xs text-primary">View all</a>
            </div>
            <div class="divide-y divide-border">
                @forelse ($upcomingVisits as $booking)
                    <div class="flex items-center justify-between gap-3 px-5 py-3">
                        <div class="min-w-0">
                            <p class="text-sm font-medium text-black truncate">{{ $booking->visitor_name }}</p>
                            <p class="text-xs text-muted truncate">{{ $booking->property?->title }}</p>
                        </div>
                        <span class="text-xs text-muted flex-shrink-0">{{ \Carbon\Carbon::parse($booking->visit_date)->format('d M') }}</span>
                    </div>
                @empty
                    <p class="px-5 py-8 text-center text-sm text-muted">No upcoming visits.</p>
                @endforelse
            </div>
        </div>

    </div>

    {{-- Top viewed --}}
    @if ($topViewed->isNotEmpty())
        <div class="mt-6 rounded-[11px] border border-border bg-white overflow-hidden">
            <div class="px-5 py-4 border-b border-border">
                <h2 class="text-sm font-semibold text-black">Most Viewed Listings</h2>
            </div>
            <div class="divide-y divide-border">
                @foreach ($topViewed as $property)
                    <a href="{{ route('manage.properties.listings.edit', $property->id) }}" class="flex items-center justify-between gap-3 px-5 py-3 hover:bg-gray-50 transition">
                        <p class="text-sm font-medium text-black truncate">{{ $property->title }}</p>
                        <span class="text-xs text-muted flex-shrink-0"><i class="fa-regular fa-eye mr-1"></i>{{ number_format($property->views_count) }}+</span>
                    </a>
                @endforeach
            </div>
        </div>
    @endif

@endsection
