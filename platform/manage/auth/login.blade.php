{{-- ---------------
-- Admin Login Page
-- --------------- --}}
@extends('manage.layouts.auth')

{{-- ---------------
-- Title
-- --------------- --}}
@section('title', 'Admin Login - Linsi Properties')

@section('content')

    {{-- ---------------
    -- Centered Card
    -- --------------- --}}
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
                            <h4 class="text-lg font-bold text-gray-800">Welcome to Linsi Properties</h4>
                            <p class="text-gray-500 text-sm mt-1">
                                Admin access panel for managing the marketplace
                            </p>
                        </div>
                    </div>

                    {{-- ---------------
                    -- Right Panel: Login Form
                    -- --------------- --}}
                    <div class="w-full md:w-1/2 p-8">

                        <h5 class="text-center text-lg font-semibold text-gray-800 mb-4">Login</h5>
                        <hr class="mb-4 border-gray-200">

                        {{-- ---------------
                        -- Error Alert
                        -- --------------- --}}
                        @if ($errors->any())
                            <div class="mb-4 p-3 bg-red-50 border border-red-200 text-red-700 rounded-lg text-sm">
                                {{ $errors->first() }}
                            </div>
                        @endif

                        {{-- ---------------
                        -- Login Form
                        -- --------------- --}}
                        <form method="POST" action="{{ route('manage.auth.login.submit') }}">
                            @csrf

                            {{-- Email --}}
                            <div class="mb-4">
                                <label for="email" class="block text-sm font-medium text-gray-700 mb-1">
                                    Email address *
                                </label>
                                <input type="email"
                                       name="email"
                                       id="email"
                                       value="{{ old('email') }}"
                                       placeholder="admin@example.com"
                                       required
                                       class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500">
                            </div>

                            {{-- Password --}}
                            <div class="mb-4">
                                <label for="password" class="block text-sm font-medium text-gray-700 mb-1">
                                    Password *
                                </label>
                                <input type="password"
                                       name="password"
                                       id="password"
                                       required
                                       class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500">
                            </div>

                            {{-- Remember Me + Forgot Password --}}
                            <div class="mb-5 flex items-center justify-between">
                                <label class="flex items-center gap-2 text-sm text-gray-600 cursor-pointer">
                                    <input type="checkbox" name="remember" class="rounded border-gray-300">
                                    Remember me
                                </label>
                                <a href="{{ route('manage.auth.forgot-password') }}"
                                   class="text-sm text-blue-600 hover:underline">
                                    Forgot Password?
                                </a>
                            </div>

                            {{-- Submit --}}
                            <button type="submit"
                                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded-lg transition text-sm">
                                Login
                            </button>

                        </form>

                    </div>

                </div>
            </div>
        </div>
    </div>

@endsection
