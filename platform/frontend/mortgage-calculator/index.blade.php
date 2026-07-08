{{-- -------------------
     Mortgage Calculator Page
     Client side amortisation estimate using the standard reducing
     balance formula, seeded with the site's default rate, term and
     down payment.
------------------- --}}
@extends('frontend.layouts.app')

@section('title', 'Mortgage Calculator - Linsi Properties')
@section('meta_description', 'Estimate your monthly mortgage repayments for a property purchase in Ongata Rongai and its environs.')

@section('content')

    <div style="background-color: #F9FAFB;">
    <div class="max-w-3xl mx-auto px-4 py-12"
        x-data="{
            price: 7000000,
            downPaymentPct: {{ $defaults['downPayment'] }},
            rate: {{ $defaults['rate'] }},
            term: {{ $defaults['term'] }},
            get downPayment() { return this.price * (this.downPaymentPct / 100); },
            get loanAmount() { return this.price - this.downPayment; },
            get monthlyPayment() {
                const monthlyRate = (this.rate / 100) / 12;
                const months = this.term * 12;
                if (monthlyRate === 0) return this.loanAmount / months;
                const factor = Math.pow(1 + monthlyRate, months);
                return this.loanAmount * monthlyRate * factor / (factor - 1);
            },
            applyPreset(rate, term, downPaymentPct) {
                this.rate = rate;
                this.term = term;
                this.downPaymentPct = downPaymentPct;
            },
            fmt(n) { return 'KES ' + Math.round(n).toLocaleString(); }
        }">

        <h1 class="text-2xl font-bold text-text mb-2">Mortgage Calculator</h1>
        <p class="text-sm text-muted mb-8">
            Estimate your monthly repayments for a property purchase. This is an estimate only, your lender's
            exact terms may differ.
        </p>

        <div class="bg-white border border-border rounded-[11px] p-6 mb-6">

            <label class="block text-xs font-semibold text-text uppercase tracking-wide mb-2">Property Price (KES)</label>
            <input type="number" x-model.number="price" class="w-full text-sm border border-border rounded-lg px-3 py-2.5 outline-none focus:border-primary mb-5">

            <label class="block text-xs font-semibold text-text uppercase tracking-wide mb-2">
                Down Payment (<span x-text="downPaymentPct"></span>%)
            </label>
            <input type="range" min="0" max="90" x-model.number="downPaymentPct" class="w-full mb-5">

            <label class="block text-xs font-semibold text-text uppercase tracking-wide mb-2">
                Interest Rate (<span x-text="rate"></span>% per year)
            </label>
            <input type="range" min="5" max="25" step="0.5" x-model.number="rate" class="w-full mb-5">

            <label class="block text-xs font-semibold text-text uppercase tracking-wide mb-2">
                Loan Term (<span x-text="term"></span> years)
            </label>
            <input type="range" min="5" max="30" x-model.number="term" class="w-full mb-2">

            @if ($presets->isNotEmpty())
                <div class="flex flex-wrap gap-2 mt-4">
                    @foreach ($presets as $preset)
                        <button type="button"
                            @click="applyPreset({{ $preset->interest_rate_pct }}, {{ $preset->term_years }}, {{ $preset->down_payment_pct }})"
                            class="text-xs px-3 py-1.5 rounded-full border border-border text-gray-600 hover:border-primary hover:text-primary transition">
                            {{ $preset->label }}
                        </button>
                    @endforeach
                </div>
            @endif
        </div>

        <div class="bg-primary text-white rounded-[11px] p-6 grid grid-cols-1 sm:grid-cols-3 gap-4 text-center">
            <div>
                <p class="text-xs uppercase tracking-wide opacity-80 mb-1">Down Payment</p>
                <p class="text-lg font-bold" x-text="fmt(downPayment)"></p>
            </div>
            <div>
                <p class="text-xs uppercase tracking-wide opacity-80 mb-1">Loan Amount</p>
                <p class="text-lg font-bold" x-text="fmt(loanAmount)"></p>
            </div>
            <div>
                <p class="text-xs uppercase tracking-wide opacity-80 mb-1">Est. Monthly Payment</p>
                <p class="text-lg font-bold" x-text="fmt(monthlyPayment)"></p>
            </div>
        </div>

        <p class="text-xs text-muted mt-6">
            Ready to find a property? Browse <a href="{{ route('frontend.for-sale') }}" class="text-primary font-semibold">properties for sale</a>
            in Ongata Rongai and its environs.
        </p>

    </div>
    </div>

@endsection
