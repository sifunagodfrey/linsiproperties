{{-- -------------------
     Admin Visit Bookings - List
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Visit Bookings - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Visit Bookings</h1>
        <p class="text-sm text-muted">Property viewing requests from the public site.</p>
    </div>

    @include('manage.partials.alerts')

    <form method="GET" class="mb-5 flex flex-wrap items-center gap-3">
        <select name="status" class="rounded-xl border border-border bg-white px-4 py-2.5 text-sm outline-none focus:border-primary">
            <option value="">Any status</option>
            @foreach (['pending' => 'Pending', 'confirmed' => 'Confirmed', 'completed' => 'Completed', 'rejected' => 'Rejected', 'cancelled' => 'Cancelled'] as $v => $l)
                <option value="{{ $v }}" {{ request('status') === $v ? 'selected' : '' }}>{{ $l }}</option>
            @endforeach
        </select>
        <button type="submit" class="rounded-xl bg-primary px-5 py-2.5 text-sm font-medium text-white">Filter</button>
    </form>

    <div class="space-y-3">
        @forelse ($bookings as $booking)
            <div class="rounded-[11px] border border-border bg-white p-4">
                <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <div class="min-w-0">
                        <p class="font-medium text-black truncate">{{ $booking->visitor_name }}</p>
                        <p class="text-xs text-muted truncate">{{ $booking->property?->title }}</p>
                        <p class="text-xs text-muted mt-1">
                            <i class="fa-regular fa-calendar mr-1"></i>{{ \Carbon\Carbon::parse($booking->visit_date)->format('d M Y') }}
                            at {{ \Carbon\Carbon::parse($booking->visit_time)->format('h:i A') }}
                            <span class="mx-1">-</span>
                            <a href="tel:{{ $booking->visitor_phone }}" class="text-primary">{{ $booking->visitor_phone }}</a>
                        </p>
                        @if ($booking->status === 'rejected' && $booking->rejection_reason)
                            <p class="text-xs text-rose-500 mt-1">Reason: {{ $booking->rejection_reason }}</p>
                        @endif
                    </div>

                    <div class="flex items-center gap-2 flex-shrink-0">
                        <span class="inline-flex rounded-full px-3 py-1 text-xs font-semibold
                            {{ $booking->status === 'confirmed' ? 'bg-emerald-100 text-emerald-800' : ($booking->status === 'pending' ? 'bg-amber-100 text-amber-800' : ($booking->status === 'completed' ? 'bg-blue-100 text-blue-700' : 'bg-rose-100 text-rose-700')) }}">
                            {{ $booking->status_label }}
                        </span>
                    </div>
                </div>

                @if (in_array($booking->status, ['pending', 'confirmed']))
                    <div class="flex flex-wrap items-center gap-2 mt-3 pt-3 border-t border-border" x-data="{ rejecting: false }">
                        @if ($booking->status === 'pending')
                            <form method="POST" action="{{ route('manage.bookings.confirm', $booking->id) }}">
                                @csrf
                                <button type="submit" class="rounded-xl bg-emerald-600 px-4 py-2 text-xs font-medium text-white hover:opacity-90"><i class="fa-solid fa-check mr-1"></i> Confirm</button>
                            </form>
                            <button type="button" @click="rejecting = !rejecting" class="rounded-xl border border-rose-200 bg-rose-50 px-4 py-2 text-xs font-medium text-rose-600 hover:bg-rose-100"><i class="fa-solid fa-xmark mr-1"></i> Reject</button>
                        @endif

                        @if ($booking->status === 'confirmed')
                            <form method="POST" action="{{ route('manage.bookings.complete', $booking->id) }}">
                                @csrf
                                <button type="submit" class="rounded-xl bg-blue-600 px-4 py-2 text-xs font-medium text-white hover:opacity-90"><i class="fa-solid fa-flag-checkered mr-1"></i> Mark Completed</button>
                            </form>
                        @endif

                        <form method="POST" action="{{ route('manage.bookings.cancel', $booking->id) }}" onsubmit="return confirm('Cancel this visit?')">
                            @csrf
                            <button type="submit" class="rounded-xl border border-border px-4 py-2 text-xs font-medium text-muted hover:bg-slate-100">Cancel</button>
                        </form>

                        {{-- Reject with reason --}}
                        <form method="POST" action="{{ route('manage.bookings.reject', $booking->id) }}" x-show="rejecting" x-cloak class="flex items-center gap-2 w-full mt-2">
                            @csrf
                            <input type="text" name="rejection_reason" placeholder="Reason (optional)" class="flex-1 rounded-xl border border-border px-3 py-2 text-xs outline-none focus:border-primary">
                            <button type="submit" class="rounded-xl bg-rose-600 px-4 py-2 text-xs font-medium text-white">Confirm Reject</button>
                        </form>
                    </div>
                @endif
            </div>
        @empty
            <div class="rounded-[11px] border border-border bg-white px-4 py-12 text-center text-sm text-muted">No visit bookings yet.</div>
        @endforelse
    </div>

    <div class="mt-6">{{ $bookings->links() }}</div>

@endsection
