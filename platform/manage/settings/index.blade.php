{{-- -------------------
     Admin Settings
     Two independent forms: site details (identity, contact, social,
     mortgage defaults) and email (SMTP plus Brevo API).
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Settings - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <h1 class="text-2xl font-semibold text-black">Settings</h1>
        <p class="text-sm text-muted">Site identity, contact details and email configuration.</p>
    </div>

    @include('manage.partials.alerts')

    @php $s = fn ($k, $d = '') => old($k, $settings[$k] ?? $d); @endphp

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">

        {{-- Site settings --}}
        <form method="POST" action="{{ route('manage.settings.update') }}" class="space-y-6">
            @csrf

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Site and Contact</h2>

                <label class="block text-xs font-medium text-muted mb-1">Site Name</label>
                <input type="text" name="site_name" value="{{ $s('site_name', 'Linsi Properties') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">

                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Contact Email</label>
                        <input type="email" name="contact_email" value="{{ $s('contact_email') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Phone</label>
                        <input type="text" name="contact_phone" value="{{ $s('contact_phone') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">WhatsApp (2547...)</label>
                        <input type="text" name="contact_whatsapp" value="{{ $s('contact_whatsapp') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Address</label>
                        <input type="text" name="contact_address" value="{{ $s('contact_address') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                </div>
            </div>

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Social Links</h2>
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    @foreach (['social_facebook' => 'Facebook', 'social_instagram' => 'Instagram', 'social_twitter' => 'X (Twitter)', 'social_tiktok' => 'TikTok', 'social_youtube' => 'YouTube', 'social_linkedin' => 'LinkedIn'] as $key => $label)
                        <div>
                            <label class="block text-xs font-medium text-muted mb-1">{{ $label }}</label>
                            <input type="text" name="{{ $key }}" value="{{ $s($key) }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                        </div>
                    @endforeach
                </div>
            </div>

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Mortgage Calculator Defaults</h2>
                <div class="grid grid-cols-3 gap-4">
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Rate (%)</label>
                        <input type="number" step="0.1" name="mortgage_default_rate" value="{{ $s('mortgage_default_rate', '13') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Term (years)</label>
                        <input type="number" name="mortgage_default_term" value="{{ $s('mortgage_default_term', '20') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Down Pmt (%)</label>
                        <input type="number" step="0.1" name="mortgage_default_down_payment" value="{{ $s('mortgage_default_down_payment', '20') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                </div>
                <label class="block text-xs font-medium text-muted mb-1 mt-4">Currency Symbol</label>
                <input type="text" name="currency_symbol" value="{{ $s('currency_symbol', 'KES') }}" class="w-full sm:w-32 rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
            </div>

            <button type="submit" class="rounded-2xl bg-primary px-6 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Save Site Settings</button>
        </form>

        {{-- Email settings --}}
        <form method="POST" action="{{ route('manage.settings.email.update') }}" class="space-y-6">
            @csrf

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Outgoing Email (Brevo)</h2>
                <p class="text-xs text-muted mb-4">Used for inquiry confirmations, agent alerts and account emails. Leave the API key blank to keep the current one.</p>

                <label class="block text-xs font-medium text-muted mb-1">Sender Name</label>
                <input type="text" name="brevo_sender_name" value="{{ old('brevo_sender_name', $brevo->sender_name ?? 'Linsi Properties') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">

                <label class="block text-xs font-medium text-muted mb-1">Sender Email</label>
                <input type="email" name="brevo_sender_email" value="{{ old('brevo_sender_email', $brevo->sender_email ?? '') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">

                <label class="block text-xs font-medium text-muted mb-1">Brevo API Key</label>
                <input type="password" name="brevo_api_key" placeholder="{{ ($brevo->api_key ?? '') ? 'Leave blank to keep current key' : 'Enter your Brevo API key' }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
            </div>

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">SMTP (optional fallback)</h2>
                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Host</label>
                        <input type="text" name="mail_host" value="{{ old('mail_host', $email->mail_host ?? '') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Port</label>
                        <input type="number" name="mail_port" value="{{ old('mail_port', $email->mail_port ?? '') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Username</label>
                        <input type="text" name="mail_username" value="{{ old('mail_username', $email->mail_username ?? '') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Password</label>
                        <input type="password" name="mail_password" placeholder="Leave blank to keep current" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Encryption</label>
                        <input type="text" name="mail_encryption" value="{{ old('mail_encryption', $email->mail_encryption ?? 'tls') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">From Address</label>
                        <input type="email" name="mail_from_address" value="{{ old('mail_from_address', $email->mail_from_address ?? '') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">From Name</label>
                        <input type="text" name="mail_from_name" value="{{ old('mail_from_name', $email->mail_from_name ?? 'Linsi Properties') }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                </div>
            </div>

            <button type="submit" class="rounded-2xl bg-primary px-6 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Save Email Settings</button>
        </form>

    </div>

@endsection
