{{-- -------------------
     Admin Properties - Features
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Property Features - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Property Features</h1>
        <p class="text-sm text-muted">Amenities listings can be tagged with, like Swimming Pool or Borehole.</p>
    </div>

    @include('manage.partials.alerts')

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

        <div class="lg:col-span-1">
            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Add Feature</h2>
                <form method="POST" action="{{ route('manage.properties.features.store') }}" class="space-y-3">
                    @csrf
                    <input type="text" name="name" placeholder="Name" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    <input type="text" name="icon" placeholder="Icon class e.g. fas fa-wifi" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    <input type="number" name="display_order" placeholder="Display order" value="0" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    <label class="inline-flex items-center gap-2 text-sm"><input type="checkbox" name="is_active" value="1" checked class="rounded border-border"> Active</label>
                    <button type="submit" class="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Add Feature</button>
                </form>
            </div>
        </div>

        <div class="lg:col-span-2 space-y-3">
            @forelse ($features as $feature)
                <div class="rounded-[11px] border border-border bg-white p-4" x-data="{ editing: false }">
                    <div class="flex items-center justify-between gap-3" x-show="!editing">
                        <div class="flex items-center gap-3">
                            <span class="w-9 h-9 rounded-lg bg-primary/10 text-primary flex items-center justify-center"><i class="{{ $feature->icon ?: 'fas fa-check' }}"></i></span>
                            <div>
                                <p class="font-medium text-black">{{ $feature->name }}</p>
                                <p class="text-xs text-muted">{{ $feature->properties_count }} listings - {{ $feature->is_active ? 'Active' : 'Hidden' }}</p>
                            </div>
                        </div>
                        <div class="flex items-center gap-1.5">
                            <button @click="editing = true" class="w-8 h-8 rounded-xl border border-border text-muted hover:text-black hover:bg-slate-100"><i class="fa-solid fa-pen text-xs"></i></button>
                            <form method="POST" action="{{ route('manage.properties.features.destroy', $feature->id) }}" onsubmit="return confirm('Delete this feature?')">
                                @csrf @method('DELETE')
                                <button type="submit" class="w-8 h-8 rounded-xl border border-rose-200 bg-rose-50 text-rose-600 hover:bg-rose-100"><i class="fa-solid fa-trash text-xs"></i></button>
                            </form>
                        </div>
                    </div>
                    <form method="POST" action="{{ route('manage.properties.features.update', $feature->id) }}" x-show="editing" x-cloak class="space-y-2">
                        @csrf @method('PUT')
                        <input type="text" name="name" value="{{ $feature->name }}" required class="w-full rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                        <input type="text" name="icon" value="{{ $feature->icon }}" placeholder="Icon class" class="w-full rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                        <input type="number" name="display_order" value="{{ $feature->display_order }}" class="w-full rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                        <label class="inline-flex items-center gap-2 text-sm"><input type="checkbox" name="is_active" value="1" {{ $feature->is_active ? 'checked' : '' }} class="rounded border-border"> Active</label>
                        <div class="flex gap-2">
                            <button type="submit" class="rounded-xl bg-primary px-4 py-2 text-sm font-medium text-white">Save</button>
                            <button type="button" @click="editing = false" class="text-sm text-muted">Cancel</button>
                        </div>
                    </form>
                </div>
            @empty
                <p class="text-sm text-muted">No features yet.</p>
            @endforelse

            <div>{{ $features->links() }}</div>
        </div>

    </div>

@endsection
