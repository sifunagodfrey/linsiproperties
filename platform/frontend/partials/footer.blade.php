{{-- -------------------
     Footer
     Brand story, quick links, company links and contact details with
     social icons, finished with a slim bottom bar.
------------------- --}}
<footer class="w-full bg-secondary text-white">

    <div class="max-w-7xl mx-auto px-4 md:px-6 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-10"
        style="padding-top: 4.5rem; padding-bottom: 3rem;">

        {{-- About --}}
        <div class="lg:pr-6">

            <a href="{{ route('frontend.home') }}" class="inline-flex items-center mb-5">
                <img src="{{ url('public/images/linsi-properties-logo.png') }}" alt="Linsi Properties" class="h-14 w-auto">
            </a>

            <p class="text-sm leading-relaxed text-white/90">
                Linsi Properties lists land, houses, apartments and commercial property for sale and rent in
                Ongata Rongai and its environs, including Ngong, Kiserian, Langata and Kitengela.
            </p>

            <a href="{{ route('frontend.about') }}"
                class="inline-flex items-center gap-1.5 mt-4 text-sm font-semibold text-white hover:opacity-80 transition">
                Learn More <i class="fas fa-arrow-right text-[10px]"></i>
            </a>

        </div>

        {{-- Quick Links --}}
        <div>
            <h3 class="text-sm font-bold uppercase tracking-wider text-white mb-5">Quick Links</h3>
            <ul class="space-y-3 text-sm">
                <li><a href="{{ route('frontend.for-sale') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Property for Sale</a></li>
                <li><a href="{{ route('frontend.for-rent') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Property for Rent</a></li>
                <li><a href="{{ route('frontend.locations.show', 'ongata-rongai') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Property in Ongata Rongai</a>
                </li>
                <li><a href="{{ route('frontend.agents') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Our Agents</a></li>
                <li><a href="{{ route('frontend.mortgage-calculator') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Mortgage Calculator</a></li>
            </ul>
        </div>

        {{-- Our Company --}}
        <div>
            <h3 class="text-sm font-bold uppercase tracking-wider text-white mb-5">Our Company</h3>
            <ul class="space-y-3 text-sm">
                <li><a href="{{ route('frontend.about') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">About Linsi Properties</a></li>
                <li><a href="{{ route('frontend.blog') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Blog</a></li>
                <li><a href="{{ route('frontend.faq') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">FAQs</a></li>
                <li><a href="{{ route('frontend.contact') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Contact Us</a></li>
                <li><a href="{{ route('frontend.privacy-policy.public') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Privacy Policy</a></li>
                <li><a href="{{ route('frontend.terms') }}"
                        class="text-white/85 hover:text-white hover:pl-1 transition-all">Terms and Conditions</a></li>
            </ul>
        </div>

        {{-- Contact --}}
        <div>
            <h3 class="text-sm font-bold uppercase tracking-wider text-white mb-5">Get in Touch</h3>
            <ul class="space-y-3.5 text-sm">
                @if ($site['email'] ?? null)
                    <li>
                        <a href="mailto:{{ $site['email'] }}"
                            class="flex items-center gap-3 text-white/90 hover:text-white transition group">
                            <span class="w-7 flex items-center justify-center text-white text-lg flex-shrink-0"><i
                                    class="fas fa-envelope text-xs"></i></span>
                            <span class="break-all">{{ $site['email'] }}</span>
                        </a>
                    </li>
                @endif
                @if ($site['phone'] ?? null)
                    <li>
                        <a href="{{ $site['phone_href'] }}"
                            class="flex items-center gap-3 text-white/90 hover:text-white transition group">
                            <span class="w-7 flex items-center justify-center text-white text-lg flex-shrink-0"><i
                                    class="fas fa-phone-alt text-xs"></i></span>
                            <span>{{ $site['phone'] }}</span>
                        </a>
                    </li>
                @endif
                @if ($site['whatsapp_url'] ?? null)
                    <li>
                        <a href="{{ $site['whatsapp_url'] }}" target="_blank" rel="noopener"
                            class="flex items-center gap-3 text-white/90 hover:text-white transition group">
                            <span class="w-7 flex items-center justify-center text-white text-lg flex-shrink-0"><i
                                    class="fab fa-whatsapp text-sm"></i></span>
                            <span>Chat on WhatsApp</span>
                        </a>
                    </li>
                @endif
                @if ($site['address'] ?? null)
                    <li class="flex items-center gap-3 text-white/90">
                        <span class="w-7 flex items-center justify-center text-white text-lg flex-shrink-0"><i
                                class="fas fa-map-marker-alt text-xs"></i></span>
                        <span>{{ $site['address'] }}</span>
                    </li>
                @endif
            </ul>

            @if (!empty($site['socials'] ?? []))
                <div class="flex items-center gap-2 mt-6">
                    @php
                        $socialIcons = [
                            'facebook' => 'fab fa-facebook-f',
                            'instagram' => 'fab fa-instagram',
                            'twitter' => 'fab fa-x-twitter',
                            'tiktok' => 'fab fa-tiktok',
                            'youtube' => 'fab fa-youtube',
                            'linkedin' => 'fab fa-linkedin-in',
                        ];
                    @endphp
                    @foreach ($site['socials'] as $network => $url)
                        <a href="{{ $url }}" target="_blank" rel="noopener"
                            aria-label="{{ ucfirst($network) }}"
                            class="w-8 h-8 rounded-full bg-primary text-white flex items-center justify-center hover:opacity-80 hover:-translate-y-0.5 transition-all flex-shrink-0">
                            <i class="{{ $socialIcons[$network] ?? 'fas fa-link' }} text-sm"></i>
                        </a>
                    @endforeach
                </div>
            @endif
        </div>

    </div>

    <div class="bg-primary text-white">
        <div
            class="max-w-7xl mx-auto px-4 md:px-6 py-4 flex flex-col sm:flex-row items-center justify-between gap-2 text-xs">
            <p>&copy; {{ date('Y') }} Linsi Properties. All rights reserved.</p>
            <p>Property for sale and rent in Ongata Rongai and its environs</p>
            <p>Designed by <a href="https://suweka.com/" target="_blank" rel="noopener"
                    class="font-semibold hover:underline">Suweka</a></p>
        </div>
    </div>

</footer>
