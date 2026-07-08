{{-- -------------------
     Agents Directory
     Describes the Linsi Properties agent team and how they work,
     rather than listing individual profiles.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', 'Our Agents - Linsi Properties')
@section('meta_description', 'Meet the Linsi Properties team: licensed, local agents helping you buy, sell and rent property in Ongata Rongai and its environs.')

@section('content')

    <div style="background-color: #F9FAFB;">
    <div class="max-w-7xl mx-auto px-4 py-10">

        <h1 class="text-2xl font-bold text-text mb-2">Our Agents</h1>
        <p class="text-sm text-muted mb-8 max-w-2xl">
            Every listing on Linsi Properties is handled by an agent who knows Ongata Rongai and its
            surrounding towns firsthand, not a call centre reading from a script.
        </p>

        <div class="grid grid-cols-1 sm:grid-cols-3 gap-5 mb-10">
            <div class="bg-white border border-border rounded-[11px] p-5">
                <span class="w-10 h-10 rounded-lg bg-primary/10 text-primary flex items-center justify-center mb-3">
                    <i class="fas fa-id-card"></i>
                </span>
                <p class="text-sm font-bold text-text mb-1">Vetted and Accountable</p>
                <p class="text-xs text-gray-500 leading-relaxed">
                    Every agent listing on Linsi Properties is verified before their listings go live, so the
                    person you speak to is the person responsible for the property.
                </p>
            </div>
            <div class="bg-white border border-border rounded-[11px] p-5">
                <span class="w-10 h-10 rounded-lg bg-primary/10 text-primary flex items-center justify-center mb-3">
                    <i class="fas fa-map-location-dot"></i>
                </span>
                <p class="text-sm font-bold text-text mb-1">Local Market Knowledge</p>
                <p class="text-xs text-gray-500 leading-relaxed">
                    Our agents work Ongata Rongai, Ngong, Kiserian, Langata and Kitengela daily, so they can speak
                    to pricing, title status and neighbourhood detail that a generic listing can't.
                </p>
            </div>
            <div class="bg-white border border-border rounded-[11px] p-5">
                <span class="w-10 h-10 rounded-lg bg-primary/10 text-primary flex items-center justify-center mb-3">
                    <i class="fas fa-clock"></i>
                </span>
                <p class="text-sm font-bold text-text mb-1">Responsive</p>
                <p class="text-xs text-gray-500 leading-relaxed">
                    Send a message or request a viewing directly from any listing and an agent follows up quickly,
                    rather than leaving you waiting on a generic inbox.
                </p>
            </div>
        </div>

        <div class="bg-white border border-border rounded-[11px] p-6 md:p-8 mb-6">
            <h2 class="text-lg font-bold text-text mb-3">How our agents work with you</h2>
            <div class="text-sm text-gray-600 leading-relaxed space-y-3 max-w-3xl">
                <p>
                    When you inquire about a property, your message goes straight to the agent managing that
                    listing, so you get a direct, informed answer rather than a generic reply. Agents can confirm
                    availability, negotiate on price where a listing is negotiable, and arrange a viewing at a
                    time that works for you.
                </p>
                <p>
                    Looking for something specific in Ongata Rongai? Browse our
                    <a href="{{ route('frontend.properties') }}" class="text-primary font-semibold">current listings</a>,
                    check out property <a href="{{ route('frontend.for-sale') }}" class="text-primary font-semibold">for sale</a>
                    or <a href="{{ route('frontend.for-rent') }}" class="text-primary font-semibold">for rent</a>,
                    or <a href="{{ route('frontend.contact') }}" class="text-primary font-semibold">contact us</a>
                    directly and we'll match you with the right agent.
                </p>
            </div>
        </div>

    </div>
    </div>

@endsection
