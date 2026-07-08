{{-- -------------------
     Admin Inquiries - Thread
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Inquiry - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <a href="{{ route('manage.inquiries.index') }}" class="text-xs text-muted hover:text-primary"><i class="fa-solid fa-arrow-left mr-1"></i> Back to Inquiries</a>
        <h1 class="text-2xl font-semibold text-black mt-1">Inquiry from {{ $inquiry->sender_name }}</h1>
    </div>

    @include('manage.partials.alerts')

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

        {{-- Thread --}}
        <div class="lg:col-span-2 space-y-4">

            <div class="rounded-[11px] border border-border bg-white p-5">
                <p class="text-xs text-muted mb-1">Original message</p>
                <p class="text-sm text-black mb-3">{{ $inquiry->message ?: 'No message provided.' }}</p>
                <p class="text-xs text-muted">Sent {{ $inquiry->created_at->format('d M Y, h:i A') }}</p>
            </div>

            @forelse ($inquiry->replies as $reply)
                <div class="rounded-[11px] border border-border bg-primary/5 p-5 ml-6">
                    <p class="text-sm text-black mb-2">{{ $reply->message }}</p>
                    <p class="text-xs text-muted">{{ $reply->sender?->name ?? 'Staff' }} - {{ $reply->created_at->format('d M Y, h:i A') }}</p>
                </div>
            @empty
                <p class="text-sm text-muted ml-6">No replies yet.</p>
            @endforelse

            {{-- Reply form --}}
            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-3">Add a reply</h2>
                <form method="POST" action="{{ route('manage.inquiries.reply', $inquiry->id) }}" class="space-y-3">
                    @csrf
                    <textarea name="message" rows="4" required placeholder="Type your reply to {{ $inquiry->sender_name }}..."
                        class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary"></textarea>
                    <button type="submit" class="rounded-xl bg-primary px-5 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Save Reply</button>
                </form>
                <p class="text-xs text-muted mt-2">This records the reply in the thread. Contact the sender directly using their details to respond.</p>
            </div>

        </div>

        {{-- Sidebar --}}
        <div class="lg:col-span-1 space-y-4">

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-3">Contact</h2>
                <dl class="space-y-2 text-sm">
                    <div><dt class="text-xs text-muted">Name</dt><dd class="text-black">{{ $inquiry->sender_name }}</dd></div>
                    <div><dt class="text-xs text-muted">Email</dt><dd><a href="mailto:{{ $inquiry->sender_email }}" class="text-primary break-all">{{ $inquiry->sender_email }}</a></dd></div>
                    @if ($inquiry->sender_phone)
                        <div><dt class="text-xs text-muted">Phone</dt><dd><a href="tel:{{ $inquiry->sender_phone }}" class="text-primary">{{ $inquiry->sender_phone }}</a></dd></div>
                    @endif
                </dl>
            </div>

            @if ($inquiry->property)
                <div class="rounded-[11px] border border-border bg-white p-5">
                    <h2 class="text-sm font-semibold text-black mb-3">Property</h2>
                    <p class="text-sm text-black mb-2">{{ $inquiry->property->title }}</p>
                    <a href="{{ route('manage.properties.listings.edit', $inquiry->property->id) }}" class="text-xs text-primary">Open listing</a>
                </div>
            @endif

            @if ($inquiry->visitBooking)
                <div class="rounded-[11px] border border-border bg-white p-5">
                    <h2 class="text-sm font-semibold text-black mb-3">Visit Request</h2>
                    <p class="text-sm text-black">{{ \Carbon\Carbon::parse($inquiry->visitBooking->visit_date)->format('d M Y') }} at {{ \Carbon\Carbon::parse($inquiry->visitBooking->visit_time)->format('h:i A') }}</p>
                    <p class="text-xs text-muted mt-1">Status: {{ $inquiry->visitBooking->status_label }}</p>
                    <a href="{{ route('manage.bookings.index') }}" class="text-xs text-primary mt-2 inline-block">Manage in Visit Bookings</a>
                </div>
            @endif

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-3">Status</h2>
                <form method="POST" action="{{ route('manage.inquiries.status', $inquiry->id) }}" class="space-y-3">
                    @csrf
                    <select name="status" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        @foreach (['new' => 'New', 'read' => 'Read', 'replied' => 'Replied', 'closed' => 'Closed'] as $v => $l)
                            <option value="{{ $v }}" {{ $inquiry->status === $v ? 'selected' : '' }}>{{ $l }}</option>
                        @endforeach
                    </select>
                    <button type="submit" class="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-medium text-white">Update Status</button>
                </form>

                <form method="POST" action="{{ route('manage.inquiries.destroy', $inquiry->id) }}" onsubmit="return confirm('Delete this inquiry permanently?')" class="mt-3">
                    @csrf @method('DELETE')
                    <button type="submit" class="w-full rounded-xl border border-rose-200 bg-rose-50 px-4 py-2.5 text-sm font-medium text-rose-600 hover:bg-rose-100 transition">Delete Inquiry</button>
                </form>
            </div>

        </div>

    </div>

@endsection
