{{-- -------------------
     Property Rail
     A horizontally scrollable row of property cards with small
     left/right controls. Shows a partial next card at the edge (4.5
     columns on desktop, 2.5 on mobile) as a visual cue that the row
     scrolls. Used for Featured Listings, Properties for Sale and
     Recently Listed.
------------------- --}}
@php
    $properties = $properties ?? collect();
    $title = $title ?? '';
    $viewAllRoute = $viewAllRoute ?? null;
@endphp

@if ($properties->isNotEmpty())
    <section class="mb-14" x-data="{
        scrollBy(amount) { this.$refs.rail.scrollBy({ left: amount, behavior: 'smooth' }); }
    }">
        <div class="flex items-center justify-between mb-5">
            <h2 class="text-xl md:text-2xl font-bold text-text">{{ $title }}</h2>
            <div class="flex items-center gap-3">
                @if ($viewAllRoute)
                    <a href="{{ $viewAllRoute }}"
                        class="text-sm font-semibold text-primary hover:opacity-80 transition">View All</a>
                @endif
                <div class="hidden sm:flex items-center gap-1.5">
                    <button type="button" aria-label="Scroll left" @click="scrollBy(-320)"
                        class="w-8 h-8 rounded-full border border-border flex items-center justify-center text-gray-500 hover:border-primary hover:text-primary transition">
                        <i class="fas fa-chevron-left text-xs"></i>
                    </button>
                    <button type="button" aria-label="Scroll right" @click="scrollBy(320)"
                        class="w-8 h-8 rounded-full border border-border flex items-center justify-center text-gray-500 hover:border-primary hover:text-primary transition">
                        <i class="fas fa-chevron-right text-xs"></i>
                    </button>
                </div>
            </div>
        </div>

        <div x-ref="rail" class="no-scrollbar flex gap-4 overflow-x-auto snap-x snap-mandatory scroll-smooth pb-1">
            @foreach ($properties as $property)
                <div class="w-[calc((100%-1rem)/2.5)] sm:w-[calc((100%-2rem)/3.5)] lg:w-[calc((100%-4rem)/4.5)] flex-shrink-0 snap-start">
                    @include('frontend.partials.property-card', ['property' => $property])
                </div>
            @endforeach
        </div>
    </section>
@endif
