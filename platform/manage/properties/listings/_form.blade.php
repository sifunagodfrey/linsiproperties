{{-- -------------------
     Shared Property Form
     Used by both the create and edit screens. Expects $property to be
     null on create, or a Property model on edit, plus the reference
     collections passed from the controller.
------------------- --}}
@php
    $property      = $property ?? null;
    $loc           = $property?->location;
    $selectedFeat  = $property ? $property->features->pluck('id')->all() : [];
    $val = fn ($field, $default = '') => old($field, $property->$field ?? $default);
@endphp

<div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

    {{-- Main column --}}
    <div class="lg:col-span-2 space-y-6">

        {{-- Basics --}}
        <div class="rounded-[11px] border border-border bg-white p-5">
            <h2 class="text-sm font-semibold text-black mb-4">Basic Details</h2>

            <label class="block text-xs font-medium text-muted mb-1">Title</label>
            <input type="text" name="title" value="{{ $val('title') }}" required
                class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">

            <label class="block text-xs font-medium text-muted mb-1">Description</label>
            @include('manage.partials.rich-text-editor', ['name' => 'description', 'value' => $val('description')])

            <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Listing Type</label>
                    <select name="listing_type" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        <option value="sale" {{ $val('listing_type') === 'sale' ? 'selected' : '' }}>For Sale</option>
                        <option value="rent" {{ $val('listing_type') === 'rent' ? 'selected' : '' }}>For Rent</option>
                    </select>
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Category</label>
                    <select name="category_id" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        @foreach ($categories as $category)
                            <option value="{{ $category->id }}" {{ (int) $val('category_id') === $category->id ? 'selected' : '' }}>{{ $category->name }}</option>
                        @endforeach
                    </select>
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Subcategory</label>
                    <select name="subcategory_id" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        <option value="">None</option>
                        @foreach ($subcategories as $sub)
                            <option value="{{ $sub->id }}" {{ (int) $val('subcategory_id') === $sub->id ? 'selected' : '' }}>{{ $sub->name }}</option>
                        @endforeach
                    </select>
                </div>
            </div>
        </div>

        {{-- Pricing --}}
        <div class="rounded-[11px] border border-border bg-white p-5">
            <h2 class="text-sm font-semibold text-black mb-4">Pricing</h2>
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Price (KES)</label>
                    <input type="number" step="0.01" name="price" value="{{ $val('price') }}"
                        class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Min Price (optional)</label>
                    <input type="number" step="0.01" name="price_min" value="{{ $val('price_min') }}"
                        class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Max Price (optional)</label>
                    <input type="number" step="0.01" name="price_max" value="{{ $val('price_max') }}"
                        class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
            </div>
            <label class="inline-flex items-center gap-2 mt-4 text-sm">
                <input type="checkbox" name="is_negotiable" value="1" {{ $val('is_negotiable') ? 'checked' : '' }} class="rounded border-border">
                Price is negotiable
            </label>
        </div>

        {{-- Specs --}}
        <div class="rounded-[11px] border border-border bg-white p-5">
            <h2 class="text-sm font-semibold text-black mb-4">Size and Rooms</h2>
            <div class="grid grid-cols-2 sm:grid-cols-4 gap-4">
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Bedrooms</label>
                    <input type="number" name="bedrooms" value="{{ $val('bedrooms') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Bathrooms</label>
                    <input type="number" name="bathrooms" value="{{ $val('bathrooms') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Toilets</label>
                    <input type="number" name="toilets" value="{{ $val('toilets') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Parking</label>
                    <input type="number" name="parking_spaces" value="{{ $val('parking_spaces') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Land Size</label>
                    <input type="text" name="land_size" value="{{ $val('land_size') }}" placeholder="e.g. 1/8 Acre" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Area (sq ft)</label>
                    <input type="number" step="0.01" name="area_sqft" value="{{ $val('area_sqft') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Year Built</label>
                    <input type="number" name="year_built" value="{{ $val('year_built') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Floor Number</label>
                    <input type="number" name="floor_number" value="{{ $val('floor_number') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
            </div>
            <label class="block text-xs font-medium text-muted mb-1 mt-4">YouTube Tour URL (optional)</label>
            <input type="url" name="youtube_url" value="{{ $val('youtube_url') }}" placeholder="https://www.youtube.com/watch?v=..." class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
        </div>

        {{-- Location --}}
        <div class="rounded-[11px] border border-border bg-white p-5">
            <h2 class="text-sm font-semibold text-black mb-4">Location</h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">County</label>
                    <select name="county_id" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        @foreach ($counties as $county)
                            <option value="{{ $county->id }}" {{ (int) old('county_id', $loc->county_id ?? 34) === $county->id ? 'selected' : '' }}>{{ $county->name }}</option>
                        @endforeach
                    </select>
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Town</label>
                    <select name="town_id" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        <option value="">None</option>
                        @foreach ($towns as $town)
                            <option value="{{ $town->id }}" {{ (int) old('town_id', $loc->town_id ?? 0) === $town->id ? 'selected' : '' }}>{{ $town->name }}</option>
                        @endforeach
                    </select>
                </div>
            </div>
            <label class="block text-xs font-medium text-muted mb-1 mt-4">Address / Estate</label>
            <input type="text" name="address_line" value="{{ old('address_line', $loc->address_line ?? '') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">
            <div class="grid grid-cols-2 gap-4">
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Latitude (optional)</label>
                    <input type="text" name="latitude" value="{{ old('latitude', $loc->latitude ?? '') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
                <div>
                    <label class="block text-xs font-medium text-muted mb-1">Longitude (optional)</label>
                    <input type="text" name="longitude" value="{{ old('longitude', $loc->longitude ?? '') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                </div>
            </div>
            <label class="inline-flex items-center gap-2 mt-4 text-sm">
                <input type="checkbox" name="hide_exact_location" value="1" {{ old('hide_exact_location', $loc->hide_exact_location ?? false) ? 'checked' : '' }} class="rounded border-border">
                Hide exact map location on the public page
            </label>
        </div>

        {{-- Features --}}
        <div class="rounded-[11px] border border-border bg-white p-5">
            <h2 class="text-sm font-semibold text-black mb-4">Features and Amenities</h2>
            <div class="grid grid-cols-2 sm:grid-cols-3 gap-2">
                @foreach ($features as $feature)
                    <label class="inline-flex items-center gap-2 text-sm">
                        <input type="checkbox" name="features[]" value="{{ $feature->id }}"
                            {{ in_array($feature->id, old('features', $selectedFeat)) ? 'checked' : '' }} class="rounded border-border">
                        {{ $feature->name }}
                    </label>
                @endforeach
            </div>
        </div>

        {{-- Specifications (key/value attributes) --}}
        <div class="rounded-[11px] border border-border bg-white p-5" x-data="{ rows: {{ $property && $property->attributes->isNotEmpty() ? $property->attributes->count() : 1 }} }">
            <h2 class="text-sm font-semibold text-black mb-4">Specifications</h2>
            <p class="text-xs text-muted mb-3">Free form details such as Title Deed, Tenure or Furnishing.</p>

            @php $attrs = $property?->attributes ?? collect(); @endphp
            <div class="space-y-2">
                @forelse ($attrs as $attr)
                    <div class="grid grid-cols-2 gap-2">
                        <input type="text" name="attr_keys[]" value="{{ $attr->label }}" placeholder="Label" class="rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                        <input type="text" name="attr_values[]" value="{{ $attr->attribute_value }}" placeholder="Value" class="rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                    </div>
                @empty
                    <div class="grid grid-cols-2 gap-2">
                        <input type="text" name="attr_keys[]" placeholder="Label" class="rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                        <input type="text" name="attr_values[]" placeholder="Value" class="rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary">
                    </div>
                @endforelse
            </div>

            <div class="grid grid-cols-2 gap-2 mt-2" id="extra-attr-rows"></div>
            <button type="button" class="mt-3 text-xs font-semibold text-primary"
                onclick="const c=document.getElementById('extra-attr-rows');c.insertAdjacentHTML('beforeend','<input type=\'text\' name=\'attr_keys[]\' placeholder=\'Label\' class=\'rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary\'><input type=\'text\' name=\'attr_values[]\' placeholder=\'Value\' class=\'rounded-xl border border-border px-3 py-2 text-sm outline-none focus:border-primary\'>');">
                <i class="fa-solid fa-plus mr-1"></i> Add another row
            </button>
        </div>

    </div>

    {{-- Sidebar --}}
    <div class="lg:col-span-1 space-y-6">

        {{-- Publish box --}}
        <div class="rounded-[11px] border border-border bg-white p-5">
            <h2 class="text-sm font-semibold text-black mb-4">Publishing</h2>

            <label class="block text-xs font-medium text-muted mb-1">Status</label>
            <select name="status" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">
                @foreach (['active' => 'Published', 'draft' => 'Draft', 'pending_review' => 'Pending Review', 'archived' => 'Archived'] as $v => $l)
                    <option value="{{ $v }}" {{ $val('status', 'draft') === $v ? 'selected' : '' }}>{{ $l }}</option>
                @endforeach
            </select>

            <label class="block text-xs font-medium text-muted mb-1">Availability</label>
            <select name="property_status" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">
                @foreach (['open' => 'Available', 'occupied' => 'Occupied', 'sold' => 'Sold / Let'] as $v => $l)
                    <option value="{{ $v }}" {{ $val('property_status', 'open') === $v ? 'selected' : '' }}>{{ $l }}</option>
                @endforeach
            </select>

            <label class="block text-xs font-medium text-muted mb-1">Label</label>
            <select name="label_id" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">
                <option value="">None</option>
                @foreach ($labels as $label)
                    <option value="{{ $label->id }}" {{ (int) $val('label_id') === $label->id ? 'selected' : '' }}>{{ $label->name }}</option>
                @endforeach
            </select>

            <label class="block text-xs font-medium text-muted mb-1">Agent</label>
            <select name="agent_id" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">
                @foreach ($agents as $agent)
                    <option value="{{ $agent->id }}" {{ (int) $val('agent_id', auth()->id()) === $agent->id ? 'selected' : '' }}>{{ $agent->name }}</option>
                @endforeach
            </select>

            <label class="inline-flex items-center gap-2 text-sm">
                <input type="checkbox" name="is_featured" value="1" {{ $val('is_featured') ? 'checked' : '' }} class="rounded border-border">
                Featured listing
            </label>
        </div>

        {{-- Images --}}
        <div class="rounded-[11px] border border-border bg-white p-5">
            <h2 class="text-sm font-semibold text-black mb-4">Photos</h2>

            @if ($property && $property->images->isNotEmpty())
                <div class="grid grid-cols-3 gap-2 mb-4">
                    @foreach ($property->images as $image)
                        <div class="relative group">
                            <img src="{{ $image->url }}" alt="" class="w-full h-20 object-cover rounded-lg {{ $image->is_cover ? 'ring-2 ring-primary' : '' }}">
                            <div class="absolute inset-0 bg-black/50 opacity-0 group-hover:opacity-100 transition flex items-center justify-center gap-1.5 rounded-lg">
                                @unless ($image->is_cover)
                                    <button type="button" title="Set as cover" onclick="document.getElementById('cover-{{ $image->id }}').submit()"
                                        class="w-7 h-7 rounded-full bg-white text-primary text-xs"><i class="fa-solid fa-star"></i></button>
                                @endunless
                                <button type="button" title="Delete" onclick="if(confirm('Remove this photo?'))document.getElementById('del-{{ $image->id }}').submit()"
                                    class="w-7 h-7 rounded-full bg-white text-rose-600 text-xs"><i class="fa-solid fa-trash"></i></button>
                            </div>
                        </div>
                    @endforeach
                </div>
            @endif

            <label class="block text-xs font-medium text-muted mb-1">Upload photos</label>
            <input type="file" name="images[]" multiple accept="image/*"
                class="w-full text-xs text-muted file:mr-3 file:rounded-lg file:border-0 file:bg-primary file:px-3 file:py-2 file:text-white">
            <p class="text-xs text-muted mt-2">JPG, PNG or WebP, up to 6MB each. The first photo becomes the cover unless you set another.</p>
        </div>

        {{-- Save --}}
        <div class="flex items-center gap-3">
            <button type="submit" class="w-full rounded-2xl bg-primary px-6 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">
                {{ $property ? 'Save Changes' : 'Save Property' }}
            </button>
        </div>

    </div>

</div>
