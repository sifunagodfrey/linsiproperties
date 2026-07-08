{{-- -------------------
     Admin Agents - Edit Profile
------------------- --}}
@extends('manage.layouts.app')

@section('title', 'Edit Agent - Linsi Properties Admin')

@section('content')

    <div class="mb-6">
        <a href="{{ route('manage.agents.index') }}" class="text-xs text-muted hover:text-primary"><i class="fa-solid fa-arrow-left mr-1"></i> Back to Agents</a>
        <h1 class="text-2xl font-semibold text-black mt-1">Edit Agent Profile</h1>
    </div>

    @include('manage.partials.alerts')

    <form method="POST" action="{{ route('manage.agents.update', $agent->id) }}" enctype="multipart/form-data" class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        @csrf

        <div class="lg:col-span-2 space-y-6">
            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Profile</h2>

                <label class="block text-xs font-medium text-muted mb-1">Display Name</label>
                <input type="text" name="display_name" value="{{ old('display_name', $agent->display_name) }}" required class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">

                <label class="block text-xs font-medium text-muted mb-1">Bio</label>
                <textarea name="bio" rows="4" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary mb-4">{{ old('bio', $agent->bio) }}</textarea>

                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">License Number</label>
                        <input type="text" name="license_number" value="{{ old('license_number', $agent->license_number) }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Years of Experience</label>
                        <input type="number" name="years_experience" value="{{ old('years_experience', $agent->years_experience) }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                </div>
            </div>

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Public Contact</h2>
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Phone</label>
                        <input type="text" name="phone_public" value="{{ old('phone_public', $agent->phone_public) }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Email</label>
                        <input type="email" name="email_public" value="{{ old('email_public', $agent->email_public) }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">WhatsApp Number</label>
                        <input type="text" name="whatsapp" value="{{ old('whatsapp', $agent->whatsapp) }}" placeholder="2547..." class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Website</label>
                        <input type="url" name="website" value="{{ old('website', $agent->website) }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Facebook URL</label>
                        <input type="url" name="facebook" value="{{ old('facebook', $agent->facebook) }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                    <div>
                        <label class="block text-xs font-medium text-muted mb-1">Instagram URL</label>
                        <input type="url" name="instagram" value="{{ old('instagram', $agent->instagram) }}" class="w-full rounded-xl border border-border px-3 py-2.5 text-sm outline-none focus:border-primary">
                    </div>
                </div>
            </div>
        </div>

        <div class="lg:col-span-1 space-y-6">
            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Photo</h2>
                <img src="{{ $agent->photo_url }}" alt="" class="w-24 h-24 rounded-full object-cover mb-3">
                <input type="file" name="profile_photo" accept="image/*" class="w-full text-xs text-muted file:mr-3 file:rounded-lg file:border-0 file:bg-primary file:px-3 file:py-2 file:text-white">
            </div>

            <div class="rounded-[11px] border border-border bg-white p-5">
                <h2 class="text-sm font-semibold text-black mb-4">Visibility</h2>
                <label class="inline-flex items-center gap-2 text-sm">
                    <input type="checkbox" name="is_active" value="1" {{ old('is_active', $agent->is_active) ? 'checked' : '' }} class="rounded border-border">
                    Active and visible on the website
                </label>
            </div>

            <div class="rounded-[11px] border border-border bg-white p-5">
                <button type="submit" class="w-full rounded-2xl bg-primary px-6 py-2.5 text-sm font-medium text-white hover:bg-primary-dark transition">Save Profile</button>
            </div>
        </div>

    </form>

@endsection
