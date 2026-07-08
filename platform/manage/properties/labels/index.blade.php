{{-- -------------------
     Admin Properties - Labels
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Property Labels - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Property Labels</h1>
        <p class="text-sm text-muted">Coloured badges like Featured, Hot Offer and New Listing.</p>
    </div>

    @include('manage.partials.alerts')

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

        <div class="lg:col-span-1">
            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Add Label</h2>
                <form method="POST" action="{{ route('manage.properties.labels.store') }}" class="space-y-3">
                    @csrf
                    <input type="text" name="name" placeholder="Name" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    <div class="grid grid-cols-2 gap-2">
                        <div>
                            <label class="block text-xs text-muted mb-1">Background</label>
                            <input type="color" name="color_hex" value="#f59e0b" class="w-full h-10 rounded-xl border border-border">
                        </div>
                        <div>
                            <label class="block text-xs text-muted mb-1">Text</label>
                            <input type="color" name="text_color_hex" value="#ffffff" class="w-full h-10 rounded-xl border border-border">
                        </div>
                    </div>
                    <label class="inline-flex items-center gap-2 text-sm"><input type="checkbox" name="is_active" value="1" checked class="rounded border-border"> Active</label>
                    <button type="submit" class="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Add Label</button>
                </form>
            </div>
        </div>

        <div class="lg:col-span-2 space-y-3">
            @forelse ($labels as $label)
                <div class="rounded-[11px] border border-border bg-white p-4" x-data="{ editing: false }">
                    <div class="flex items-center justify-between gap-3" x-show="!editing">
                        <span class="inline-flex rounded-full px-3 py-1 text-xs font-bold" style="background-color: {{ $label->color_hex }}; color: {{ $label->text_color_hex }};">{{ $label->name }}</span>
                        <div class="flex items-center gap-1.5">
                            <button @click="editing = true" class="w-8 h-8 rounded-xl border border-border text-muted hover:text-black hover:bg-slate-100"><i class="fa-solid fa-pen text-xs"></i></button>
                            <form method="POST" action="{{ route('manage.properties.labels.destroy', $label->id) }}" onsubmit="return confirm('Delete this label?')">
                                @csrf @method('DELETE')
                                <button type="submit" class="w-8 h-8 rounded-xl border border-rose-200 bg-rose-50 text-rose-600 hover:bg-rose-100"><i class="fa-solid fa-trash text-xs"></i></button>
                            </form>
                        </div>
                    </div>
                    <form method="POST" action="{{ route('manage.properties.labels.update', $label->id) }}" x-show="editing" x-cloak class="space-y-2">
                        @csrf @method('PUT')
                        <input type="text" name="name" value="{{ $label->name }}" required class="w-full rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                        <div class="grid grid-cols-2 gap-2">
                            <input type="color" name="color_hex" value="{{ $label->color_hex }}" class="w-full h-10 rounded-xl border border-border">
                            <input type="color" name="text_color_hex" value="{{ $label->text_color_hex }}" class="w-full h-10 rounded-xl border border-border">
                        </div>
                        <label class="inline-flex items-center gap-2 text-sm"><input type="checkbox" name="is_active" value="1" {{ $label->is_active ? 'checked' : '' }} class="rounded border-border"> Active</label>
                        <div class="flex gap-2">
                            <button type="submit" class="rounded-xl bg-primary px-4 py-2 text-sm font-medium text-white">Save</button>
                            <button type="button" @click="editing = false" class="text-sm text-muted">Cancel</button>
                        </div>
                    </form>
                </div>
            @empty
                <p class="text-sm text-muted">No labels yet.</p>
            @endforelse

            <div>{{ $labels->links() }}</div>
        </div>

    </div>

@endsection
