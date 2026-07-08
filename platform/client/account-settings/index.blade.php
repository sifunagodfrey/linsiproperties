{{-- -------------------
     Account Settings
------------------- --}}
@extends('client.layouts.app')

@section('title', 'Account Settings - Linsi Properties')

@section('content')

    <div class="bg-white border border-gray-200 rounded-2xl p-6 max-w-lg">

        @if (session('success'))
            <div class="bg-green-50 border border-green-200 text-green-700 text-sm rounded-xl px-4 py-3 mb-5">
                {{ session('success') }}
            </div>
        @endif

        <form method="POST" action="{{ route('client.settings.account.update') }}" class="space-y-4">
            @csrf

            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                <div>
                    <label class="text-xs text-gray-500 block mb-1.5">First Name</label>
                    <input type="text" name="first_name" value="{{ old('first_name', $user->first_name) }}" required
                        class="w-full text-sm border border-gray-200 rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                </div>
                <div>
                    <label class="text-xs text-gray-500 block mb-1.5">Last Name</label>
                    <input type="text" name="last_name" value="{{ old('last_name', $user->last_name) }}"
                        class="w-full text-sm border border-gray-200 rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                </div>
            </div>

            <div>
                <label class="text-xs text-gray-500 block mb-1.5">Email</label>
                <input type="email" value="{{ $user->email }}" disabled
                    class="w-full text-sm border border-gray-200 rounded-lg px-3 py-2.5 bg-gray-50 text-gray-400">
            </div>

            <div>
                <label class="text-xs text-gray-500 block mb-1.5">Phone</label>
                <input type="text" name="phone" value="{{ old('phone', $user->phone) }}"
                    class="w-full text-sm border border-gray-200 rounded-lg px-3 py-2.5 outline-none focus:border-primary">
            </div>

            <div class="border-t border-gray-100 pt-4">
                <p class="text-xs font-semibold text-gray-700 mb-3">Change Password (optional)</p>
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <input type="password" name="password" placeholder="New password"
                        class="w-full text-sm border border-gray-200 rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                    <input type="password" name="password_confirmation" placeholder="Confirm new password"
                        class="w-full text-sm border border-gray-200 rounded-lg px-3 py-2.5 outline-none focus:border-primary">
                </div>
            </div>

            @if ($errors->any())
                <p class="text-xs text-red-500">{{ $errors->first() }}</p>
            @endif

            <button type="submit" class="bg-primary text-white text-sm font-semibold px-6 py-2.5 rounded-full hover:opacity-90 transition">
                Save Changes
            </button>
        </form>
    </div>

@endsection
