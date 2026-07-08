{{-- -------------------
     Contact Us Page
------------------- --}}
@extends('frontend.layouts.app')

@section('title', 'Contact Linsi Properties - Ongata Rongai')
@section('meta_description', 'Get in touch with Linsi Properties for questions about property for sale and rent in Ongata Rongai and its environs.')

@section('content')

    <div style="background-color: #F9FAFB;">
    <div class="max-w-5xl mx-auto px-4 py-12">

        <h1 class="text-2xl font-bold text-text mb-2">Contact Us</h1>
        <p class="text-sm text-muted mb-8 max-w-xl">
            Have a question about a listing, or want to talk to an agent directly? Send us a message and we
            will get back to you within 1 to 2 business days.
        </p>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">

            <div class="lg:col-span-1 space-y-4">
                @if ($site['phone'] ?? null)
                    <div class="bg-white border border-border rounded-[11px] p-5">
                        <i class="fas fa-phone-alt text-primary mb-2"></i>
                        <p class="text-sm font-semibold text-text mb-1">Phone</p>
                        <a href="{{ $site['phone_href'] }}" class="text-sm text-gray-600 hover:text-primary transition">{{ $site['phone'] }}</a>
                    </div>
                @endif
                @if ($site['email'] ?? null)
                    <div class="bg-white border border-border rounded-[11px] p-5">
                        <i class="fas fa-envelope text-primary mb-2"></i>
                        <p class="text-sm font-semibold text-text mb-1">Email</p>
                        <a href="mailto:{{ $site['email'] }}" class="text-sm text-gray-600 hover:text-primary transition break-all">{{ $site['email'] }}</a>
                    </div>
                @endif
                @if ($site['address'] ?? null)
                    <div class="bg-white border border-border rounded-[11px] p-5">
                        <i class="fas fa-map-marker-alt text-primary mb-2"></i>
                        <p class="text-sm font-semibold text-text mb-1">Address</p>
                        <p class="text-sm text-gray-600">{{ $site['address'] }}</p>
                    </div>
                @endif
            </div>

            <div class="lg:col-span-2">
                <div class="bg-white border border-border rounded-[11px] p-6">

                    @if (session('success'))
                        <div class="bg-green-50 border border-green-200 text-green-700 text-sm rounded-xl px-4 py-3 mb-5">
                            {{ session('success') }}
                        </div>
                    @endif

                    <form method="POST" action="{{ route('frontend.contact.store') }}" class="space-y-4">
                        @csrf

                        <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                            <input type="text" name="name" required placeholder="Your name" value="{{ old('name') }}"
                                class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                            <input type="email" name="email" required placeholder="Your email" value="{{ old('email') }}"
                                class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                        </div>

                        <input type="text" name="phone" placeholder="Phone number (optional)" value="{{ old('phone') }}"
                            class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">

                        <textarea name="message" rows="5" required placeholder="Your message"
                            class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary resize-none">{{ old('message') }}</textarea>

                        <div>
                            <label class="text-xs text-muted block mb-1.5">Spam check: what is 4 + 7?</label>
                            <input type="number" name="captcha" required placeholder="Your answer"
                                class="w-full sm:w-40 text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                        </div>

                        @if ($errors->any())
                            <p class="text-xs text-red-500">{{ $errors->first() }}</p>
                        @endif

                        <button type="submit" class="bg-primary text-white text-sm font-semibold px-6 py-2.5 rounded-full hover:opacity-90 transition">
                            Send Message
                        </button>
                    </form>
                </div>
            </div>

        </div>

    </div>
    </div>

@endsection
