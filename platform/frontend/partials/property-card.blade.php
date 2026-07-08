{{-- -------------------
     Property Card
     Shared listing card: cover image, badges, title, location, quick
     facts and price. Used on the home page, the properties index,
     category pages, location pages, agent pages and search results.
------------------- --}}
@php
    $property = $property ?? null;
@endphp

@if ($property)
    <a href="{{ route('frontend.properties.show', $property->slug) }}"
        class="group block bg-white border border-border rounded-[11px] overflow-hidden hover:shadow-lg transition-shadow">

        <div class="relative aspect-[3/2] bg-gray-100 overflow-hidden">
            <img src="{{ $property->coverImageUrl() }}" alt="{{ $property->title }}"
                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300">

            <div class="absolute top-2 left-2 flex flex-col gap-1.5">
                <span class="text-[10px] font-bold uppercase tracking-wide px-2.5 py-1 rounded-full text-white"
                    style="background-color: {{ $property->listing_type === 'rent' ? '#8A55FF' : '#3E4FD2' }};">
                    {{ $property->listing_type_label }}
                </span>
                @if ($property->label)
                    <span class="text-[10px] font-bold uppercase tracking-wide px-2.5 py-1 rounded-full"
                        style="background-color: {{ $property->label->color_hex }}; color: {{ $property->label->text_color_hex }};">
                        {{ $property->label->name }}
                    </span>
                @endif
            </div>

            @if ($property->property_status !== 'open')
                <div class="absolute top-2 right-2">
                    <span class="text-[10px] font-bold uppercase tracking-wide px-2.5 py-1 rounded-full bg-gray-800/85 text-white">
                        {{ $property->status_label }}
                    </span>
                </div>
            @endif

            @php $photoCount = $property->images_count ?? ($property->relationLoaded('images') ? $property->images->count() : 0); @endphp
            @if ($photoCount > 1)
                <div class="absolute bottom-2 right-2 px-2 py-0.5 rounded-full bg-black/55 text-white text-[10px] font-medium flex items-center gap-1">
                    <i class="fas fa-camera text-[9px]"></i> {{ $photoCount }}
                </div>
            @endif
        </div>

        <div class="p-3.5">
            <p class="text-sm font-semibold text-text leading-snug line-clamp-2 group-hover:text-primary transition mb-1">
                {{ $property->title }}
            </p>

            @if ($property->location)
                <p class="text-xs text-muted mb-2 flex items-center gap-1.5">
                    <i class="fas fa-location-dot text-[10px]"></i>
                    <span class="truncate">{{ $property->location->display_label }}</span>
                </p>
            @endif

            @if ($property->quickFactsLine())
                <p class="text-xs text-gray-500 mb-2">{{ $property->quickFactsLine() }}</p>
            @endif

            <p class="text-sm font-bold text-red-600">{{ $property->formattedPrice() }}</p>
        </div>
    </a>
@endif
