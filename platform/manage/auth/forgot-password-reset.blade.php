{{-- ---------------
-- Admin Forgot Password - Step 3: Set New Password
-- --------------- --}}
@extends('manage.layouts.auth')

@section('title', 'Set New Password - Linsi Properties Admin')

@section('content')

    <div class="flex justify-center">
        <div class="w-full max-w-4xl">

            <div class="rounded-xl shadow-2xl overflow-hidden"
                 style="background-color: rgba(255,255,255,0.88); backdrop-filter: blur(5px);">

                <div class="flex flex-col md:flex-row">

                    {{-- ---------------
                    -- Left Panel
                    -- --------------- --}}
                    <div class="hidden md:flex md:w-1/2 items-center justify-center bg-white p-8">
                        <div class="text-center">
                            <img src="{{ url('public/images/linsi-properties-logo.png') }}"
                                 alt="Linsi Properties Logo"
                                 class="max-h-12 mx-auto mb-4">
                            <h4 class="text-lg font-bold text-gray-800">New Password</h4>
                            <p class="text-gray-500 text-sm mt-1">
                                Choose a strong password for your admin account
                            </p>
                        </div>
                    </div>

                    {{-- ---------------
                    -- Right Panel: Form
                    -- --------------- --}}
                    <div class="w-full md:w-1/2 p-8">

                        <h5 class="text-center text-lg font-semibold text-gray-800 mb-4">Set New Password</h5>
                        <hr class="mb-4 border-gray-200">

                        {{-- Errors --}}
                        @if ($errors->any())
                            <div class="mb-4 p-3 bg-red-50 border border-red-200 text-red-700 rounded-lg text-sm">
                                {{ $errors->first() }}
                            </div>
                        @endif

                        <form method="POST" action="{{ route('manage.auth.forgot-password.reset.submit') }}">
                            @csrf

                            {{-- New Password --}}
                            <div class="mb-4">
                                <label for="password" class="block text-sm font-medium text-gray-700 mb-1">
                                    New password *
                                </label>
                                <input type="password"
                                       name="password"
                                       id="password"
                                       required autofocus
                                       autocomplete="new-password"
                                       class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <p class="mt-1 text-xs text-gray-400">Minimum 8 characters</p>
                            </div>

                            {{-- Confirm Password --}}
                            <div class="mb-5">
                                <label for="password_confirmation" class="block text-sm font-medium text-gray-700 mb-1">
                                    Confirm new password *
                                </label>
                                <input type="password"
                                       name="password_confirmation"
                                       id="password_confirmation"
                                       required
                                       autocomplete="new-password"
                                       class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500">
                            </div>

                            {{-- Submit --}}
                            <button type="submit"
                                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded-lg transition text-sm">
                                Reset Password
                            </button>

                        </form>

                    </div>

                </div>
            </div>
        </div>
    </div>

@endsection
