{{-- -------------------
     Admin Properties - Listing Index
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Properties - Linsi Properties Admin')

@section('content')

    <div class="mb-6 flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between">
        <div>
            <h1 class="text-2xl font-semibold text-black">Properties</h1>
            <p class="text-sm text-muted">Manage every listing on the website.</p>
        </div>
        <a href="{{ route('manage.properties.listings.create') }}"
            class="inline-flex items-center gap-2 rounded-2xl bg-primary px-4 py-2.5 text-sm font-medium text-white transition hover:bg-primary-dark">
            <i class="fa-solid fa-plus"></i> Add Property
        </a>
    </div>

    @include('manage.partials.alerts')

    {{-- Filters --}}
    <form method="GET" class="mb-5 flex flex-wrap items-center gap-3">
        <input type="text" name="q" value="{{ request('q') }}" placeholder="Search by title..."
            class="flex-1 min-w-[200px] rounded-xl border border-border bg-white px-4 py-2.5 text-sm outline-none focus:border-primary">
        <select name="status" class="rounded-xl border border-border bg-white px-4 py-2.5 text-sm outline-none focus:border-primary">
            <option value="">Any Status</option>
            @foreach (['active' => 'Published', 'draft' => 'Draft', 'pending_review' => 'Pending Review', 'archived' => 'Archived'] as $val => $lbl)
                <option value="{{ $val }}" {{ request('status') === $val ? 'selected' : '' }}>{{ $lbl }}</option>
            @endforeach
        </select>
        <select name="type" class="rounded-xl border border-border bg-white px-4 py-2.5 text-sm outline-none focus:border-primary">
            <option value="">Sale or Rent</option>
            <option value="sale" {{ request('type') === 'sale' ? 'selected' : '' }}>For Sale</option>
            <option value="rent" {{ request('type') === 'rent' ? 'selected' : '' }}>For Rent</option>
        </select>
        <button type="submit" class="rounded-xl bg-primary px-5 py-2.5 text-sm font-medium text-white">Filter</button>
    </form>

    <div class="overflow-hidden rounded-[11px] border border-border bg-white shadow-sm">
        <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-border text-sm">
                <thead class="bg-gray-50 text-left text-xs uppercase tracking-wide text-muted">
                    <tr>
                        <th class="px-4 py-3">Property</th>
                        <th class="px-4 py-3">Type</th>
                        <th class="px-4 py-3">Location</th>
                        <th class="px-4 py-3">Price</th>
                        <th class="px-4 py-3">Status</th>
                        <th class="px-4 py-3 text-right">Actions</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-border bg-white">
                    @forelse ($properties as $property)
                        <tr class="hover:bg-slate-50">
                            <td class="px-4 py-3">
                                <div class="flex items-center gap-3">
                                    <img src="{{ $property->coverImageUrl() }}" alt="" class="w-12 h-12 rounded-lg object-cover bg-gray-100 flex-shrink-0">
                                    <div class="min-w-0">
                                        <p class="font-medium text-black truncate max-w-xs">{{ $property->title }}</p>
                                        <p class="text-xs text-muted">{{ $property->category?->name }} - {{ $property->images_count }} photos</p>
                                    </div>
                                </div>
                            </td>
                            <td class="px-4 py-3">{{ $property->listing_type_label }}</td>
                            <td class="px-4 py-3 text-muted">{{ $property->location?->town?->name ?? '-' }}</td>
                            <td class="px-4 py-3 font-medium text-black">{{ $property->formattedPrice() }}</td>
                            <td class="px-4 py-3">
                                <span class="inline-flex rounded-full px-3 py-1 text-xs font-semibold
                                    {{ $property->status === 'active' ? 'bg-emerald-100 text-emerald-800' : 'bg-slate-100 text-slate-600' }}">
                                    {{ ucfirst(str_replace('_', ' ', $property->status)) }}
                                </span>
                            </td>
                            <td class="px-4 py-3 text-right">
                                <div class="inline-flex items-center gap-1">
                                    <a href="{{ route('manage.properties.listings.edit', $property->id) }}" title="Edit"
                                        class="inline-flex items-center justify-center w-8 h-8 rounded-xl border border-border bg-white text-muted hover:bg-slate-100 hover:text-black transition">
                                        <i class="fa-solid fa-pen text-xs"></i>
                                    </a>
                                    <form method="POST" action="{{ route('manage.properties.listings.toggle-publish', $property->id) }}">
                                        @csrf
                                        <button type="submit" title="{{ $property->status === 'active' ? 'Unpublish' : 'Publish' }}"
                                            class="inline-flex items-center justify-center w-8 h-8 rounded-xl border transition
                                                {{ $property->status === 'active' ? 'border-slate-200 bg-slate-50 text-slate-600' : 'border-emerald-200 bg-emerald-50 text-emerald-700' }}">
                                            <i class="fa-solid {{ $property->status === 'active' ? 'fa-toggle-on' : 'fa-toggle-off' }} text-xs"></i>
                                        </button>
                                    </form>
                                    <form method="POST" action="{{ route('manage.properties.listings.destroy', $property->id) }}"
                                          onsubmit="return confirm('Delete this property and all its photos permanently?')">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" title="Delete"
                                            class="inline-flex items-center justify-center w-8 h-8 rounded-xl border border-rose-200 bg-rose-50 text-rose-600 hover:bg-rose-100 transition">
                                            <i class="fa-solid fa-trash text-xs"></i>
                                        </button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="6" class="px-4 py-12 text-center text-sm text-muted">
                                <div class="flex flex-col items-center gap-3">
                                    <i class="fa-solid fa-building text-3xl text-slate-300"></i>
                                    <span>No properties yet. Add your first listing.</span>
                                </div>
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>

    <div class="mt-6">{{ $properties->links() }}</div>

@endsection
