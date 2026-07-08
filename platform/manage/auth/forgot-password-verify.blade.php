{{-- ---------------
-- Admin Forgot Password - Step 2: Enter Reset Code
-- --------------- --}}
@extends('manage.layouts.auth')

@section('title', 'Enter Reset Code - Linsi Properties Admin')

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
                            <h4 class="text-lg font-bold text-gray-800">Check Your Inbox</h4>
                            <p class="text-gray-500 text-sm mt-1">
                                Enter the 6-digit code sent to your email
                            </p>
                        </div>
                    </div>

                    {{-- ---------------
                    -- Right Panel: Form
                    -- --------------- --}}
                    <div class="w-full md:w-1/2 p-8">

                        <h5 class="text-center text-lg font-semibold text-gray-800 mb-1">Verification Code</h5>
                        <p class="text-center text-sm text-gray-500 mb-4">
                            Sent to <strong>{{ $email }}</strong>
                        </p>
                        <hr class="mb-4 border-gray-200">

                        {{-- Errors --}}
                        @if ($errors->any())
                            <div class="mb-4 p-3 bg-red-50 border border-red-200 text-red-700 rounded-lg text-sm">
                                {{ $errors->first() }}
                            </div>
                        @endif

                        {{-- Success --}}
                        @if (session('success'))
                            <div class="mb-4 p-3 bg-emerald-50 border border-emerald-200 text-emerald-700 rounded-lg text-sm">
                                {{ session('success') }}
                            </div>
                        @endif

                        <form method="POST" action="{{ route('manage.auth.forgot-password.verify.submit') }}">
                            @csrf

                            {{-- Code --}}
                            <div class="mb-4">
                                <label for="code" class="block text-sm font-medium text-gray-700 mb-1">
                                    Reset code *
                                </label>
                                <input type="text"
                                       name="code"
                                       id="code"
                                       value="{{ old('code') }}"
                                       required autofocus
                                       maxlength="6"
                                       inputmode="numeric"
                                       autocomplete="one-time-code"
                                       placeholder="000000"
                                       class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm text-center tracking-widest font-mono focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <p class="mt-1 text-xs text-gray-400">The code expires in 15 minutes.</p>
                            </div>

                            {{-- Submit --}}
                            <button type="submit"
                                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded-lg transition text-sm">
                                Verify Code
                            </button>

                        </form>

                        <p class="mt-5 text-center text-sm text-gray-500">
                            Didn't receive a code?
                            <a href="{{ route('manage.auth.forgot-password') }}" class="text-blue-600 hover:underline">
                                Try again
                            </a>
                        </p>

                    </div>

                </div>
            </div>
        </div>
    </div>

@endsection
