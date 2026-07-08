{{-- -------------------
     Admin Properties - Locations
     Counties are fixed (all 47 Kenyan counties). Admins manage the
     towns within each county and the areas within each town.
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Locations - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Locations</h1>
        <p class="text-sm text-muted">Manage the towns and areas listings can be tagged to. Counties are fixed.</p>
    </div>

    @include('manage.partials.alerts')

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">

        {{-- Towns --}}
        <div>
            <div class="rounded-[11px] border border-border bg-white p-5 mb-4">
                <h2 class="text-sm font-semibold text-black mb-4">Add Town</h2>
                <form method="POST" action="{{ route('manage.properties.locations.towns.store') }}" class="space-y-3">
                    @csrf
                    <select name="county_id" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        <option value="">Select county</option>
                        @foreach ($counties as $county)
                            <option value="{{ $county->id }}" {{ $county->slug === 'kajiado' ? 'selected' : '' }}>{{ $county->name }}</option>
                        @endforeach
                    </select>
                    <input type="text" name="name" placeholder="Town name" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    <label class="inline-flex items-center gap-2 text-sm"><input type="checkbox" name="is_active" value="1" checked class="rounded border-border"> Active</label>
                    <button type="submit" class="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Add Town</button>
                </form>
            </div>

            <div class="rounded-[11px] border border-border bg-white overflow-hidden">
                <div class="px-5 py-3 border-b border-border"><h2 class="text-sm font-semibold text-black">Towns</h2></div>
                <div class="max-h-[480px] overflow-y-auto divide-y divide-border">
                    @foreach ($towns as $town)
                        <div class="flex items-center justify-between gap-3 px-5 py-3">
                            <div>
                                <p class="text-sm font-medium text-black">{{ $town->name }}</p>
                                <p class="text-xs text-muted">{{ $town->county?->name }}{{ $town->is_active ? '' : ' - Hidden' }}</p>
                            </div>
                            <form method="POST" action="{{ route('manage.properties.locations.towns.destroy', $town->id) }}" onsubmit="return confirm('Delete this town?')">
                                @csrf @method('DELETE')
                                <button type="submit" class="w-8 h-8 rounded-xl border border-rose-200 bg-rose-50 text-rose-600 hover:bg-rose-100"><i class="fa-solid fa-trash text-xs"></i></button>
                            </form>
                        </div>
                    @endforeach
                </div>
            </div>
        </div>

        {{-- Areas --}}
        <div>
            <div class="rounded-[11px] border border-border bg-white p-5 mb-4">
                <h2 class="text-sm font-semibold text-black mb-4">Add Area</h2>
                <form method="POST" action="{{ route('manage.properties.locations.areas.store') }}" class="space-y-3">
                    @csrf
                    <select name="town_id" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        <option value="">Select town</option>
                        @foreach ($towns as $town)
                            <option value="{{ $town->id }}">{{ $town->name }} ({{ $town->county?->name }})</option>
                        @endforeach
                    </select>
                    <input type="text" name="name" placeholder="Area / neighbourhood name" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    <label class="inline-flex items-center gap-2 text-sm"><input type="checkbox" name="is_active" value="1" checked class="rounded border-border"> Active</label>
                    <button type="submit" class="w-full rounded-xl bg-primary px-4 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Add Area</button>
                </form>
            </div>

            <div class="rounded-[11px] border border-border bg-white overflow-hidden">
                <div class="px-5 py-3 border-b border-border"><h2 class="text-sm font-semibold text-black">Areas</h2></div>
                <div class="max-h-[480px] overflow-y-auto divide-y divide-border">
                    @forelse ($areas as $area)
                        <div class="flex items-center justify-between gap-3 px-5 py-3">
                            <div>
                                <p class="text-sm font-medium text-black">{{ $area->name }}</p>
                                <p class="text-xs text-muted">{{ $area->town?->name }}</p>
                            </div>
                            <form method="POST" action="{{ route('manage.properties.locations.areas.destroy', $area->id) }}" onsubmit="return confirm('Delete this area?')">
                                @csrf @method('DELETE')
                                <button type="submit" class="w-8 h-8 rounded-xl border border-rose-200 bg-rose-50 text-rose-600 hover:bg-rose-100"><i class="fa-solid fa-trash text-xs"></i></button>
                            </form>
                        </div>
                    @empty
                        <p class="px-5 py-6 text-sm text-muted">No areas added yet.</p>
                    @endforelse
                </div>
            </div>
        </div>

    </div>

@endsection
