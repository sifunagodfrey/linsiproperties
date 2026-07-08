{{-- -------------------
     About Us Page
     Written to directly answer who Linsi Properties is and where it
     operates, with Ongata Rongai as the lead market.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', 'About Linsi Properties - Property Agency in Ongata Rongai')
@section('meta_description', 'Linsi Properties is a property listing agency based in Ongata Rongai, Kajiado County, serving Ongata Rongai, Ngong, Kiserian, Langata and Kitengela.')

@section('content')

    <div style="background-color: #F9FAFB;">
    <div class="max-w-4xl mx-auto px-4 py-12">

        <h1 class="text-2xl md:text-3xl font-bold text-text mb-4">About Linsi Properties</h1>

        <div class="bg-white border border-border rounded-[11px] p-6 mb-8">
            <p class="text-sm text-gray-600 leading-relaxed">
                Linsi Properties is a property listing agency focused on Ongata Rongai and its environs.
                We list land, houses, apartments, townhouses, commercial space and off-plan projects for sale
                and rent, working with agents who know the local market well.
            </p>
        </div>

        <div class="grid grid-cols-3 gap-4 mb-8">
            <div class="bg-white border border-border rounded-[11px] p-4 text-center">
                <p class="text-xl font-bold text-primary">{{ $activeListings }}</p>
                <p class="text-xs text-muted">Active Listings</p>
            </div>
            <div class="bg-white border border-border rounded-[11px] p-4 text-center">
                <p class="text-xl font-bold text-primary">{{ $agentCount }}</p>
                <p class="text-xs text-muted">Agents</p>
            </div>
            <div class="bg-white border border-border rounded-[11px] p-4 text-center">
                <p class="text-xl font-bold text-primary">{{ $townCount }}</p>
                <p class="text-xs text-muted">Towns Covered</p>
            </div>
        </div>

        <h2 class="text-lg font-bold text-text mb-3">Where We Operate</h2>
        <p class="text-sm text-gray-600 leading-relaxed mb-6">
            Ongata Rongai is our primary market and where most of our listings are concentrated. We also list
            property across the wider area, including Ngong, Kiserian, Langata and Kitengela, all within
            Kajiado County, as well as select listings in other parts of Kenya.
        </p>

        <h2 class="text-lg font-bold text-text mb-3">What We List</h2>
        <p class="text-sm text-gray-600 leading-relaxed mb-6">
            Our catalogue covers residential and agricultural land, apartments, bungalows, maisonettes, villas,
            townhouses, office space, retail shops, warehouses and off-plan development projects, available
            for both sale and rent.
        </p>

        <h2 class="text-lg font-bold text-text mb-3">How to Reach Us</h2>
        <p class="text-sm text-gray-600 leading-relaxed mb-6">
            Browse any listing and use the inquiry form to send a message or schedule a visit, or
            <a href="{{ route('frontend.contact') }}" class="text-primary font-semibold">contact us directly</a>.
            You can also view our full <a href="{{ route('frontend.agents') }}" class="text-primary font-semibold">agent directory</a>
            to reach a specific agent.
        </p>

        <div class="flex flex-wrap gap-3 mt-8">
            <a href="{{ route('frontend.locations.show', 'ongata-rongai') }}" class="bg-primary text-white text-sm font-semibold px-5 py-2.5 rounded-full hover:opacity-90 transition">
                Browse Property in Ongata Rongai
            </a>
            <a href="{{ route('frontend.contact') }}" class="border border-border text-sm font-semibold px-5 py-2.5 rounded-full hover:border-primary hover:text-primary transition">
                Contact Us
            </a>
        </div>

    </div>
    </div>

@endsection
