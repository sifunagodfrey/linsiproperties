{{-- ---------------
-- Admin Forgot Password - Step 1: Enter Email
-- --------------- --}}
@extends('manage.layouts.auth')

@section('title', 'Forgot Password - Linsi Properties Admin')

@section('content')

    <div class="flex justify-center">
        <div class="w-full max-w-4xl">

            <div class="rounded-xl shadow-2xl overflow-hidden"
                 style="background-color: rgba(255,255,255,0.88); backdrop-filter: blur(5px);">

                <div class="flex flex-col md:flex-row">

                    {{-- ---------------
                    -- Left Panel: Logo + Tagline
                    -- --------------- --}}
                    <div class="hidden md:flex md:w-1/2 items-center justify-center bg-white p-8">
                        <div class="text-center">
                            <img src="{{ url('public/images/linsi-properties-logo.png') }}"
                                 alt="Linsi Properties Logo"
                                 class="max-h-12 mx-auto mb-4">
                            <h4 class="text-lg font-bold text-gray-800">Account Recovery</h4>
                            <p class="text-gray-500 text-sm mt-1">
                                A verification code will be sent to your registered email
                            </p>
                        </div>
                    </div>

                    {{-- ---------------
                    -- Right Panel: Form
                    -- --------------- --}}
                    <div class="w-full md:w-1/2 p-8">

                        <h5 class="text-center text-lg font-semibold text-gray-800 mb-4">Reset Password</h5>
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

                        <form method="POST" action="{{ route('manage.auth.forgot-password.send') }}">
                            @csrf

                            {{-- Email --}}
                            <div class="mb-5">
                                <label for="email" class="block text-sm font-medium text-gray-700 mb-1">
                                    Admin email address *
                                </label>
                                <input type="email"
                                       name="email"
                                       id="email"
                                       value="{{ old('email') }}"
                                       placeholder="admin@example.com"
                                       required autofocus
                                       class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500">
                            </div>

                            {{-- Submit --}}
                            <button type="submit"
                                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded-lg transition text-sm">
                                Send Reset Code
                            </button>

                        </form>

                        <p class="mt-5 text-center text-sm text-gray-500">
                            <a href="{{ route('manage.auth.login') }}" class="text-blue-600 hover:underline">
                                Back to login
                            </a>
                        </p>

                    </div>

                </div>
            </div>
        </div>
    </div>

@endsection
