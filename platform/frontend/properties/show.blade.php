{{-- -------------------
     Property Detail Page
     Full listing page: image gallery, a direct answer summary for
     answer engines, price, specifications, features, location,
     agent contact card, inquiry and schedule a visit forms, and
     related listings. The og:image is the property's own cover
     photo so shared links preview correctly.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', $property->title . ' - Linsi Properties')
@section('meta_description', $property->excerpt())
@section('og_title', $property->title)
@section('og_description', $property->excerpt())
@section('og_image', $property->coverImageUrl())
@section('og_type', 'product')

@push('structured_data')
<script type="application/ld+json">{!! json_encode(array_filter([
    '@context'    => 'https://schema.org',
    '@type'       => 'Product',
    'name'        => $property->title,
    'description' => $property->excerpt(300),
    'image'       => $property->images->pluck('url')->values()->all(),
    'offers'      => array_filter([
        '@type'           => 'Offer',
        'priceCurrency'   => 'KES',
        'price'           => $property->price ? (string) $property->price : null,
        'availability'    => $property->property_status === 'open' ? 'https://schema.org/InStock' : 'https://schema.org/OutOfStock',
        'businessFunction' => $property->listing_type === 'rent' ? 'https://schema.org/LeaseOut' : 'https://schema.org/Sell',
    ]),
]), JSON_UNESCAPED_SLASHES) !!}</script>

<script type="application/ld+json">{!! json_encode([
    '@context' => 'https://schema.org',
    '@type'    => 'FAQPage',
    'mainEntity' => [
        [
            '@type' => 'Question',
            'name'  => 'How much does this property cost?',
            'acceptedAnswer' => [
                '@type' => 'Answer',
                'text'  => $property->title . ' is listed at ' . $property->formattedPrice() . ($property->is_negotiable ? ', and the price is negotiable.' : '.'),
            ],
        ],
        [
            '@type' => 'Question',
            'name'  => 'Where is this property located?',
            'acceptedAnswer' => [
                '@type' => 'Answer',
                'text'  => $property->location ? $property->title . ' is located in ' . $property->location->display_label . '.' : 'Contact Linsi Properties for the exact location of this listing.',
            ],
        ],
        [
            '@type' => 'Question',
            'name'  => 'Is this property still available?',
            'acceptedAnswer' => [
                '@type' => 'Answer',
                'text'  => $property->property_status === 'open' ? 'Yes, this property is currently available.' : 'This property is currently ' . strtolower($property->status_label) . '. Contact the agent to ask about similar listings.',
            ],
        ],
    ],
], JSON_UNESCAPED_SLASHES) !!}</script>
@endpush

@section('content')

    <div class="bg-gray-50 border-b border-border">
        <div class="max-w-7xl mx-auto px-4 py-2.5 text-xs text-gray-500 flex items-center gap-2 overflow-x-auto whitespace-nowrap">
            <a href="{{ route('frontend.home') }}" class="hover:text-primary transition">Home</a>
            <i class="fas fa-chevron-right text-gray-300 text-[10px]"></i>
            <a href="{{ route('frontend.property-categories.show', $property->category->slug) }}" class="hover:text-primary transition">{{ $property->category->name }}</a>
            <i class="fas fa-chevron-right text-gray-300 text-[10px]"></i>
            <span class="text-gray-800 font-medium">{{ $property->title }}</span>
        </div>
    </div>

    @if (session('success'))
        <div class="max-w-7xl mx-auto px-4 mt-4">
            <div class="bg-green-50 border border-green-200 text-green-700 text-sm rounded-xl px-4 py-3">
                {{ session('success') }}
            </div>
        </div>
    @endif

    <div style="background-color: #F9FAFB;">
    <div class="max-w-7xl mx-auto px-4 py-6">

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">

            {{-- Main column --}}
            <div class="lg:col-span-2">

                {{-- Image gallery --}}
                @php $galleryImages = $property->images->count() ? $property->images : collect([(object) ['url' => $property->coverImageUrl(), 'alt_text' => $property->title]]); @endphp
                <div
                    x-data="{
                        active: 0,
                        total: {{ $galleryImages->count() }},
                        lightbox: false,
                        next() { this.active = (this.active + 1) % this.total; },
                        prev() { this.active = (this.active - 1 + this.total) % this.total; },
                        open() { this.lightbox = true; document.body.style.overflow = 'hidden'; },
                        close() { this.lightbox = false; document.body.style.overflow = ''; }
                    }"
                    @keydown.window.arrow-right="next()"
                    @keydown.window.arrow-left="prev()"
                    @keydown.window.escape="close()"
                    class="mb-6">

                    {{-- Main image --}}
                    <div class="relative aspect-[4/3] sm:aspect-[16/9] bg-gray-200 rounded-2xl overflow-hidden mb-2 group">
                        @foreach ($galleryImages as $i => $image)
                            <img x-show="active === {{ $i }}" x-cloak src="{{ $image->url }}"
                                alt="{{ ($image->alt_text ?? null) ?: $property->title }}"
                                @click="open()"
                                class="w-full h-full object-cover cursor-zoom-in">
                        @endforeach

                        @if ($galleryImages->count() > 1)
                            {{-- Prev / Next arrows --}}
                            <button type="button" @click.stop="prev()" aria-label="Previous image"
                                class="absolute left-2 top-1/2 -translate-y-1/2 w-9 h-9 rounded-full bg-black/45 text-white flex items-center justify-center hover:bg-black/70 transition opacity-0 group-hover:opacity-100">
                                <i class="fas fa-chevron-left text-sm"></i>
                            </button>
                            <button type="button" @click.stop="next()" aria-label="Next image"
                                class="absolute right-2 top-1/2 -translate-y-1/2 w-9 h-9 rounded-full bg-black/45 text-white flex items-center justify-center hover:bg-black/70 transition opacity-0 group-hover:opacity-100">
                                <i class="fas fa-chevron-right text-sm"></i>
                            </button>

                            {{-- Counter --}}
                            <div class="absolute bottom-2 right-2 px-2.5 py-1 rounded-full bg-black/55 text-white text-xs font-medium">
                                <span x-text="active + 1"></span> / {{ $galleryImages->count() }}
                            </div>
                        @endif

                        {{-- Expand hint --}}
                        <div class="absolute bottom-2 left-2 px-2.5 py-1 rounded-full bg-black/45 text-white text-xs flex items-center gap-1.5 opacity-0 group-hover:opacity-100 transition pointer-events-none">
                            <i class="fas fa-expand text-[10px]"></i> Click to enlarge
                        </div>
                    </div>

                    {{-- Thumbnail strip --}}
                    @if ($galleryImages->count() > 1)
                        <div class="flex gap-2 overflow-x-auto pb-1">
                            @foreach ($galleryImages as $i => $image)
                                <button type="button" @click="active = {{ $i }}" class="w-20 h-16 flex-shrink-0 rounded-lg overflow-hidden border-2 transition"
                                    :class="active === {{ $i }} ? 'border-primary' : 'border-transparent opacity-70 hover:opacity-100'">
                                    <img src="{{ $image->url }}" alt="" class="w-full h-full object-cover">
                                </button>
                            @endforeach
                        </div>
                    @endif

                    {{-- Fullscreen lightbox --}}
                    <div x-show="lightbox" x-cloak x-transition.opacity
                        class="fixed inset-0 z-[300] bg-black/90 flex items-center justify-center"
                        @click="close()">

                        <button type="button" @click="close()" aria-label="Close"
                            class="absolute top-4 right-4 w-10 h-10 rounded-full bg-white/10 text-white flex items-center justify-center hover:bg-white/25 transition">
                            <i class="fas fa-times"></i>
                        </button>

                        @foreach ($galleryImages as $i => $image)
                            <img x-show="active === {{ $i }}" x-cloak src="{{ $image->url }}"
                                alt="{{ ($image->alt_text ?? null) ?: $property->title }}"
                                @click.stop
                                class="max-h-[88vh] max-w-[92vw] object-contain rounded-lg">
                        @endforeach

                        @if ($galleryImages->count() > 1)
                            <button type="button" @click.stop="prev()" aria-label="Previous image"
                                class="absolute left-3 sm:left-6 top-1/2 -translate-y-1/2 w-11 h-11 rounded-full bg-white/10 text-white flex items-center justify-center hover:bg-white/25 transition">
                                <i class="fas fa-chevron-left"></i>
                            </button>
                            <button type="button" @click.stop="next()" aria-label="Next image"
                                class="absolute right-3 sm:right-6 top-1/2 -translate-y-1/2 w-11 h-11 rounded-full bg-white/10 text-white flex items-center justify-center hover:bg-white/25 transition">
                                <i class="fas fa-chevron-right"></i>
                            </button>

                            <div class="absolute bottom-5 left-1/2 -translate-x-1/2 px-3 py-1.5 rounded-full bg-white/10 text-white text-sm font-medium">
                                <span x-text="active + 1"></span> / {{ $galleryImages->count() }}
                            </div>
                        @endif
                    </div>
                </div>

                {{-- Title, badges, price --}}
                <div class="flex flex-wrap items-start justify-between gap-3 mb-4">
                    <div>
                        <div class="flex items-center gap-2 mb-2">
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
                            <span class="text-[10px] font-bold uppercase tracking-wide px-2.5 py-1 rounded-full bg-gray-100 text-gray-600">
                                {{ $property->status_label }}
                            </span>
                        </div>
                        <h1 class="text-xl md:text-2xl font-bold text-text mb-1">{{ $property->title }}</h1>
                        @if ($property->location)
                            <p class="text-sm text-muted flex items-center gap-1.5">
                                <i class="fas fa-location-dot text-xs"></i>
                                @if ($property->location->town)
                                    <a href="{{ route('frontend.locations.show', $property->location->town->slug) }}" class="hover:text-primary transition">{{ $property->location->display_label }}</a>
                                @else
                                    {{ $property->location->display_label }}
                                @endif
                            </p>
                        @endif
                    </div>
                    <p class="text-xl md:text-2xl font-bold text-primary whitespace-nowrap">{{ $property->formattedPrice() }}</p>
                </div>

                {{-- Quick facts --}}
                <div class="grid grid-cols-3 sm:grid-cols-4 gap-3 mb-6">
                    @if ($property->bedrooms)
                        <div class="bg-white border border-border rounded-[11px] p-3 text-center">
                            <i class="fas fa-bed text-primary mb-1"></i>
                            <p class="text-sm font-semibold text-text">{{ $property->bedrooms }}</p>
                            <p class="text-[11px] text-muted">Bedrooms</p>
                        </div>
                    @endif
                    @if ($property->bathrooms)
                        <div class="bg-white border border-border rounded-[11px] p-3 text-center">
                            <i class="fas fa-bath text-primary mb-1"></i>
                            <p class="text-sm font-semibold text-text">{{ $property->bathrooms }}</p>
                            <p class="text-[11px] text-muted">Bathrooms</p>
                        </div>
                    @endif
                    @if ($property->parking_spaces)
                        <div class="bg-white border border-border rounded-[11px] p-3 text-center">
                            <i class="fas fa-square-parking text-primary mb-1"></i>
                            <p class="text-sm font-semibold text-text">{{ $property->parking_spaces }}</p>
                            <p class="text-[11px] text-muted">Parking</p>
                        </div>
                    @endif
                    @if ($property->land_size || $property->area_sqft)
                        <div class="bg-white border border-border rounded-[11px] p-3 text-center">
                            <i class="fas fa-ruler-combined text-primary mb-1"></i>
                            <p class="text-sm font-semibold text-text">{{ $property->land_size ?: number_format((float) $property->area_sqft) . ' sq ft' }}</p>
                            <p class="text-[11px] text-muted">Size</p>
                        </div>
                    @endif
                </div>

                {{-- Direct answer summary, written for answer engines --}}
                <div class="bg-white border border-border rounded-[11px] p-5 mb-6">
                    <h2 class="text-base font-bold text-text mb-2">About this property</h2>
                    <p class="text-sm text-gray-600 leading-relaxed mb-3">
                        {{ $property->title }} is {{ $property->listing_type === 'rent' ? 'available for rent' : 'available for sale' }}
                        @if ($property->location) in {{ $property->location->display_label }} @endif
                        at {{ $property->formattedPrice() }}{{ $property->is_negotiable ? ', negotiable' : '' }}.
                    </p>
                    @if ($property->description)
                        <div class="text-sm text-gray-600 leading-relaxed [&_p]:mb-3 [&_p:last-child]:mb-0">
                            {!! $property->description !!}
                        </div>
                    @endif
                </div>

                {{-- Features --}}
                @if ($property->features->isNotEmpty())
                    <div class="bg-white border border-border rounded-[11px] p-5 mb-6">
                        <h2 class="text-base font-bold text-text mb-3">Features and Amenities</h2>
                        <div class="grid grid-cols-2 sm:grid-cols-3 gap-3">
                            @foreach ($property->features as $feature)
                                <p class="text-sm text-gray-600 flex items-center gap-2">
                                    <i class="{{ $feature->icon ?: 'fas fa-check' }} text-primary text-xs"></i>
                                    {{ $feature->name }}
                                </p>
                            @endforeach
                        </div>
                    </div>
                @endif

                {{-- Specifications / attributes --}}
                @if ($property->attributes->isNotEmpty())
                    <div class="bg-white border border-border rounded-[11px] p-5 mb-6">
                        <h2 class="text-base font-bold text-text mb-3">Specifications</h2>
                        <dl class="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            @foreach ($property->attributes as $attribute)
                                <div class="flex justify-between text-sm border-b border-gray-100 pb-2">
                                    <dt class="text-muted">{{ $attribute->label }}</dt>
                                    <dd class="font-semibold text-text">{{ $attribute->attribute_value }}</dd>
                                </div>
                            @endforeach
                        </dl>
                    </div>
                @endif

                {{-- Map --}}
                @if ($property->location?->hasMapCoordinates())
                    <div class="bg-white border border-border rounded-[11px] p-5 mb-6">
                        <h2 class="text-base font-bold text-text mb-3">Location</h2>
                        <div class="aspect-[16/9] rounded-xl overflow-hidden">
                            <iframe
                                src="https://www.openstreetmap.org/export/embed.html?bbox={{ $property->location->longitude - 0.01 }}%2C{{ $property->location->latitude - 0.01 }}%2C{{ $property->location->longitude + 0.01 }}%2C{{ $property->location->latitude + 0.01 }}&layer=mapnik&marker={{ $property->location->latitude }}%2C{{ $property->location->longitude }}"
                                class="w-full h-full border-0" loading="lazy"></iframe>
                        </div>
                    </div>
                @endif

                {{-- YouTube tour --}}
                @if ($property->youtube_url)
                    <div class="bg-white border border-border rounded-[11px] p-5 mb-6">
                        <h2 class="text-base font-bold text-text mb-3">Video Tour</h2>
                        <div class="aspect-video rounded-xl overflow-hidden">
                            <iframe src="{{ str_replace('watch?v=', 'embed/', $property->youtube_url) }}" class="w-full h-full border-0" allowfullscreen loading="lazy"></iframe>
                        </div>
                    </div>
                @endif

            </div>

            {{-- Sidebar: agent + inquiry forms --}}
            <div class="lg:col-span-1">
                <div class="bg-white border border-border rounded-[11px] p-5 mb-6 sticky top-4">

                    @if ($property->agent)
                        <div class="flex items-center gap-3 mb-5 pb-5 border-b border-gray-100">
                            <img src="{{ $property->agentProfile?->photo_url ?? asset('images/agent-placeholder.svg') }}" alt="{{ $property->agent->name }}" class="w-12 h-12 rounded-full object-cover flex-shrink-0">
                            <div>
                                @if ($property->agentProfile?->slug)
                                    <a href="{{ route('frontend.agents.show', $property->agentProfile->slug) }}" class="text-sm font-semibold text-text hover:text-primary transition">
                                        {{ $property->agentProfile?->display_name ?? $property->agent->name }}
                                    </a>
                                @else
                                    <p class="text-sm font-semibold text-text">{{ $property->agentProfile?->display_name ?? $property->agent->name }}</p>
                                @endif
                                <p class="text-xs text-muted">Listing Agent</p>
                            </div>
                        </div>
                    @endif

                    @if ($site['phone'] ?? null)
                        <div x-data="{ showNumber: false }" class="mb-4">
                            <button type="button"
                                @click="window.innerWidth < 768 ? (window.location.href = '{{ $site['phone_href'] }}') : (showNumber = true)"
                                class="w-full flex items-center justify-center gap-2 bg-primary text-white text-sm font-semibold py-2.5 rounded-lg hover:opacity-90 transition">
                                <i class="fas fa-phone"></i> Call Us
                            </button>
                            <p x-show="showNumber" x-cloak x-transition
                                class="mt-2 text-center text-sm font-semibold text-text bg-gray-50 border border-border rounded-lg py-2">
                                {{ $site['phone'] }}
                            </p>
                        </div>
                    @endif

                    <div x-data="{ tab: 'message' }">
                        <div class="flex gap-2 mb-4">
                            <button @click="tab = 'message'" class="flex-1 text-xs font-semibold py-2 rounded-lg transition" :class="tab === 'message' ? 'bg-primary text-white' : 'bg-gray-100 text-gray-600'">Send Message</button>
                            <button @click="tab = 'visit'" class="flex-1 text-xs font-semibold py-2 rounded-lg transition" :class="tab === 'visit' ? 'bg-primary text-white' : 'bg-gray-100 text-gray-600'">Schedule a Visit</button>
                        </div>

                        <form method="POST" action="{{ route('frontend.properties.inquire', $property->slug) }}" class="space-y-3">
                            @csrf
                            <input type="hidden" name="inquiry_type" :value="tab === 'visit' ? 'schedule_visit' : 'general'">

                            <input type="text" name="name" required placeholder="Your name" value="{{ old('name') }}"
                                class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                            <input type="email" name="email" required placeholder="Your email" value="{{ old('email') }}"
                                class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                            <input type="text" name="phone" placeholder="Phone number" value="{{ old('phone') }}"
                                class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">

                            <div x-show="tab === 'visit'" x-cloak class="grid grid-cols-2 gap-2">
                                <input type="date" name="visit_date" class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                                <input type="time" name="visit_time" class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                            </div>

                            <textarea name="message" rows="3" placeholder="Your message"
                                class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary resize-none">{{ old('message') }}</textarea>

                            @if ($errors->any())
                                <p class="text-xs text-red-500">{{ $errors->first() }}</p>
                            @endif

                            <button type="submit" class="w-full bg-primary text-white text-sm font-semibold py-2.5 rounded-lg hover:opacity-90 transition">
                                <span x-show="tab === 'message'">Send Message</span>
                                <span x-show="tab === 'visit'" x-cloak>Request Visit</span>
                            </button>
                        </form>
                    </div>

                    @if ($property->agentProfile?->whatsapp_url)
                        <a href="{{ $property->agentProfile->whatsapp_url }}" target="_blank" rel="noopener"
                            class="mt-3 w-full flex items-center justify-center gap-2 border border-border text-sm font-semibold py-2.5 rounded-lg hover:border-primary hover:text-primary transition">
                            <i class="fab fa-whatsapp"></i> WhatsApp the Agent
                        </a>
                    @endif
                </div>
            </div>

        </div>

        {{-- Related properties --}}
        @if ($related->isNotEmpty())
            <section class="mt-12">
                <h2 class="text-xl font-bold text-text mb-5">Similar Properties</h2>
                <div class="grid grid-cols-2 sm:grid-cols-2 lg:grid-cols-4 gap-4">
                    @foreach ($related as $relatedProperty)
                        @include('frontend.partials.property-card', ['property' => $relatedProperty])
                    @endforeach
                </div>
            </section>
        @endif

    </div>
    </div>

@endsection
