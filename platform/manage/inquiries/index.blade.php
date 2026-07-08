{{-- -------------------
     Admin Inquiries - List
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Inquiries - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Inquiries</h1>
        <p class="text-sm text-muted">Leads captured from property pages and the contact form.</p>
    </div>

    @include('manage.partials.alerts')

    <form method="GET" class="mb-5 flex flex-wrap items-center gap-3">
        <select name="status" class="rounded-xl border border-border bg-white px-4 py-2.5 text-sm outline-none focus:border-primary">
            <option value="">Any status</option>
            @foreach (['new' => 'New', 'read' => 'Read', 'replied' => 'Replied', 'closed' => 'Closed'] as $v => $l)
                <option value="{{ $v }}" {{ request('status') === $v ? 'selected' : '' }}>{{ $l }}</option>
            @endforeach
        </select>
        <select name="type" class="rounded-xl border border-border bg-white px-4 py-2.5 text-sm outline-none focus:border-primary">
            <option value="">Any type</option>
            <option value="general" {{ request('type') === 'general' ? 'selected' : '' }}>General</option>
            <option value="schedule_visit" {{ request('type') === 'schedule_visit' ? 'selected' : '' }}>Schedule a Visit</option>
        </select>
        <button type="submit" class="rounded-xl bg-primary px-5 py-2.5 text-sm font-medium text-white">Filter</button>
    </form>

    <div class="overflow-hidden rounded-[11px] border border-border bg-white shadow-sm">
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-border text-sm">
                <thead class="bg-gray-50 text-left text-xs uppercase tracking-wide text-muted">
                    <tr>
                        <th class="px-4 py-3">From</th>
                        <th class="px-4 py-3">Property</th>
                        <th class="px-4 py-3">Type</th>
                        <th class="px-4 py-3">Status</th>
                        <th class="px-4 py-3">Received</th>
                        <th class="px-4 py-3 text-right">Actions</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-border bg-white">
                    @forelse ($inquiries as $inquiry)
                        <tr class="hover:bg-slate-50 {{ $inquiry->status === 'new' ? 'font-medium' : '' }}">
                            <td class="px-4 py-3">
                                <p class="text-black">{{ $inquiry->sender_name }}</p>
                                <p class="text-xs text-muted">{{ $inquiry->sender_email }}</p>
                            </td>
                            <td class="px-4 py-3 text-muted truncate max-w-xs">{{ $inquiry->property?->title }}</td>
                            <td class="px-4 py-3 text-muted">{{ $inquiry->inquiry_type === 'schedule_visit' ? 'Visit' : 'General' }}</td>
                            <td class="px-4 py-3">
                                <span class="inline-flex rounded-full px-3 py-1 text-xs font-semibold
                                    {{ $inquiry->status === 'new' ? 'bg-blue-100 text-blue-700' : ($inquiry->status === 'replied' ? 'bg-emerald-100 text-emerald-800' : 'bg-slate-100 text-slate-600') }}">
                                    {{ ucfirst($inquiry->status) }}
                                </span>
                            </td>
                            <td class="px-4 py-3 text-muted text-xs">{{ $inquiry->created_at->diffForHumans() }}</td>
                            <td class="px-4 py-3 text-right">
                                <a href="{{ route('manage.inquiries.show', $inquiry->id) }}" class="inline-flex items-center justify-center w-8 h-8 rounded-xl border border-border bg-white text-muted hover:bg-slate-100 hover:text-black"><i class="fa-solid fa-eye text-xs"></i></a>
                            </td>
                        </tr>
                    @empty
                        <tr><td colspan="6" class="px-4 py-12 text-center text-sm text-muted">No inquiries yet.</td></tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>

    <div class="mt-6">{{ $inquiries->links() }}</div>

@endsection
