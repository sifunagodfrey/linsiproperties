{{-- -------------------
     Admin Agents - List
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Agents - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Agents</h1>
        <p class="text-sm text-muted">Public agent profiles that appear on the website and on listings.</p>
    </div>

    @include('manage.partials.alerts')

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

        {{-- Create profile --}}
        <div class="lg:col-span-1">
            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Add Agent Profile</h2>
                @if ($usersWithoutProfile->isEmpty())
                    <p class="text-sm text-muted">Every staff account already has a profile. Create a new staff user first to add another agent.</p>
                @else
                    <form method="POST" action="{{ route('manage.agents.store') }}" class="space-y-3">
                        @csrf
                        <select name="user_id" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                            <option value="">Select staff account</option>
                            @foreach ($usersWithoutProfile as $user)
                                <option value="{{ $user->id }}">{{ $user->name }} ({{ $user->email }})</option>
                            @endforeach
                        </select>
                        <input type="text" name="display_name" placeholder="Public display name" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        <button type="submit" class="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Create Profile</button>
                    </form>
                @endif
            </div>
        </div>

        {{-- List --}}
        <div class="lg:col-span-2 space-y-3">
            @forelse ($agents as $agent)
                <div class="rounded-[11px] border border-border bg-white p-4 flex items-center justify-between gap-3">
                    <div class="flex items-center gap-3 min-w-0">
                        <img src="{{ $agent->photo_url }}" alt="" class="w-12 h-12 rounded-full object-cover flex-shrink-0">
                        <div class="min-w-0">
                            <p class="font-medium text-black truncate">{{ $agent->display_name }}</p>
                            <p class="text-xs text-muted">{{ $agent->properties_count }} listings - {{ $agent->is_active ? 'Active' : 'Hidden' }}</p>
                        </div>
                    </div>
                    <div class="flex items-center gap-1.5 flex-shrink-0">
                        <a href="{{ route('manage.agents.edit', $agent->id) }}" class="w-8 h-8 rounded-xl border border-border text-muted hover:text-black hover:bg-slate-100 flex items-center justify-center"><i class="fa-solid fa-pen text-xs"></i></a>
                        <form method="POST" action="{{ route('manage.agents.destroy', $agent->id) }}" onsubmit="return confirm('Delete this agent profile?')">
                            @csrf @method('DELETE')
                            <button type="submit" class="w-8 h-8 rounded-xl border border-rose-200 bg-rose-50 text-rose-600 hover:bg-rose-100"><i class="fa-solid fa-trash text-xs"></i></button>
                        </form>
                    </div>
                </div>
            @empty
                <p class="text-sm text-muted">No agent profiles yet.</p>
            @endforelse

            <div>{{ $agents->links() }}</div>
        </div>

    </div>

@endsection
