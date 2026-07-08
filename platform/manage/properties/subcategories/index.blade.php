{{-- -------------------
     Admin Properties - Subcategories
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Property Subcategories - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Property Subcategories</h1>
        <p class="text-sm text-muted">Finer listing types within each category.</p>
    </div>

    @include('manage.partials.alerts')

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

        <div class="lg:col-span-1">
            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Add Subcategory</h2>
                <form method="POST" action="{{ route('manage.properties.subcategories.store') }}" class="space-y-3">
                    @csrf
                    <select name="category_id" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        <option value="">Select category</option>
                        @foreach ($categories as $category)
                            <option value="{{ $category->id }}">{{ $category->name }}</option>
                        @endforeach
                    </select>
                    <input type="text" name="name" placeholder="Name" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    <input type="number" name="display_order" placeholder="Display order" value="0" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    <label class="inline-flex items-center gap-2 text-sm"><input type="checkbox" name="is_active" value="1" checked class="rounded border-border"> Active</label>
                    <button type="submit" class="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Add Subcategory</button>
                </form>
            </div>
        </div>

        <div class="lg:col-span-2 space-y-3">
            @forelse ($subcategories as $sub)
                <div class="rounded-[11px] border border-border bg-white p-4" x-data="{ editing: false }">
                    <div class="flex items-center justify-between gap-3" x-show="!editing">
                        <div class="min-w-0">
                            <p class="font-medium text-black truncate">{{ $sub->name }}</p>
                            <p class="text-xs text-muted">{{ $sub->category?->name }} - {{ $sub->properties_count }} listings - {{ $sub->is_active ? 'Active' : 'Hidden' }}</p>
                        </div>
                        <div class="flex items-center gap-1.5 flex-shrink-0">
                            <button @click="editing = true" class="w-8 h-8 rounded-xl border border-border text-muted hover:text-black hover:bg-slate-100"><i class="fa-solid fa-pen text-xs"></i></button>
                            <form method="POST" action="{{ route('manage.properties.subcategories.destroy', $sub->id) }}" onsubmit="return confirm('Delete this subcategory?')">
                                @csrf @method('DELETE')
                                <button type="submit" class="w-8 h-8 rounded-xl border border-rose-200 bg-rose-50 text-rose-600 hover:bg-rose-100"><i class="fa-solid fa-trash text-xs"></i></button>
                            </form>
                        </div>
                    </div>
                    <form method="POST" action="{{ route('manage.properties.subcategories.update', $sub->id) }}" x-show="editing" x-cloak class="space-y-2">
                        @csrf @method('PUT')
                        <select name="category_id" class="w-full rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                            @foreach ($categories as $category)
                                <option value="{{ $category->id }}" {{ $sub->category_id === $category->id ? 'selected' : '' }}>{{ $category->name }}</option>
                            @endforeach
                        </select>
                        <input type="text" name="name" value="{{ $sub->name }}" required class="w-full rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                        <input type="number" name="display_order" value="{{ $sub->display_order }}" class="w-full rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                        <label class="inline-flex items-center gap-2 text-sm"><input type="checkbox" name="is_active" value="1" {{ $sub->is_active ? 'checked' : '' }} class="rounded border-border"> Active</label>
                        <div class="flex gap-2">
                            <button type="submit" class="rounded-xl bg-primary px-4 py-2 text-sm font-medium text-white">Save</button>
                            <button type="button" @click="editing = false" class="text-sm text-muted">Cancel</button>
                        </div>
                    </form>
                </div>
            @empty
                <p class="text-sm text-muted">No subcategories yet.</p>
            @endforelse

            <div>{{ $subcategories->links() }}</div>
        </div>

    </div>

@endsection
