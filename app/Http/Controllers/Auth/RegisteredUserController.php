<?php

/* -------------------
   Registration controller. Creates a public visitor account, with an
   optional OTP step controlled by the signup_verification setting.
   Registered visitors are not assigned a role row, since a role only
   exists for staff and agents in this schema, a plain visitor is
   simply a user with no role.
------------------- */

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\Core\Setting;
use App\Models\User;
use App\Services\ClientEmailService;
use Illuminate\Auth\Events\Registered;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\View\View;

class RegisteredUserController extends Controller
{
    // ---------------
    // Show Registration Page
    // ---------------
    public function create(): View
    {
        return view('auth.register');
    }

    // ---------------
    // Handle Registration Form - save to pending, send OTP, redirect to verify
    // ---------------
    public function store(Request $request): RedirectResponse
    {
        $request->validate([
            'first_name' => ['required', 'string', 'max:100'],
            'last_name'  => ['nullable', 'string', 'max:100'],
            'email'      => ['required', 'string', 'lowercase', 'email', 'max:150', 'unique:su_users,email'],
            'phone'      => ['required', 'string', 'max:15', 'regex:/^\+?[0-9 ]{9,15}$/'],
            'password'   => ['required', 'confirmed', 'min:6'],
        ]);

        // ---------------
        // Signup verification method - configured by the admin under
        // Settings > Login Security. Default: none (no OTP, no email).
        // ---------------
        $method = Setting::get('signup_verification', 'none') ?? 'none';

        if ($method === 'none') {
            return $this->createVerifiedUser($request);
        }

        // ---------------
        // Clear any previous pending attempt for this email
        // ---------------
        DB::table('su_pending_users')->where('email', $request->email)->delete();

        $otp = random_int(100000, 999999);

        DB::table('su_pending_users')->insert([
            'first_name'          => $request->input('first_name'),
            'last_name'           => $request->input('last_name'),
            'email'               => $request->input('email'),
            'phone'               => $request->input('phone'),
            'password_hash'       => bcrypt($request->input('password')),
            'verification_code'   => $otp,
            'expires_at'          => now()->addMinutes(15),
            'resend_available_at' => now()->addMinutes(2),
            'ip_address'          => $request->ip(),
            'user_agent'          => $request->userAgent(),
            'created_at'          => now(),
        ]);

        $emailSent = false;

        try {
            (new ClientEmailService)->sendRegistrationOtp(
                $request->input('email'),
                $request->input('first_name'),
                $otp
            );
            $emailSent = true;
        } catch (\Throwable $e) {
            Log::error('Registration OTP email failed', ['error' => $e->getMessage()]);
        }

        // ---------------
        // If the email could not be delivered, do not strand the
        // visitor: create the account directly instead of erroring out.
        // ---------------
        if (! $emailSent) {
            DB::table('su_pending_users')->where('email', $request->input('email'))->delete();

            return $this->createVerifiedUser($request);
        }

        $request->session()->put('registration_email', $request->input('email'));

        return redirect()->route('register.verify');
    }

    // ---------------
    // Create the visitor account directly (no OTP step). Used when the
    // admin has signup verification turned off, and as a graceful
    // fallback when email delivery is unavailable.
    // ---------------
    private function createVerifiedUser(Request $request): RedirectResponse
    {
        $user = User::create([
            'first_name' => $request->input('first_name'),
            'last_name'  => $request->input('last_name'),
            'email'      => $request->input('email'),
            'phone'      => $request->input('phone'),
            'password'   => bcrypt($request->input('password')),
        ]);

        event(new Registered($user));

        Auth::login($user);

        return redirect()->route('client.dashboard');
    }

    public function showVerify(Request $request): View|RedirectResponse
    {
        if (! $request->session()->has('registration_email')) {
            return redirect()->route('register');
        }

        return view('auth.verify-registration', [
            'email' => $request->session()->get('registration_email'),
        ]);
    }

    // ---------------
    // Handle OTP Verification - create account on success
    // ---------------
    public function verify(Request $request): RedirectResponse
    {
        $email = $request->session()->get('registration_email');

        if (! $email) {
            return redirect()->route('register');
        }

        $request->validate([
            'code' => ['required', 'digits:6'],
        ]);

        $pending = DB::table('su_pending_users')
            ->where('email', $email)
            ->where('verification_code', $request->input('code'))
            ->first();

        if (! $pending) {
            return back()->withErrors(['code' => 'Invalid verification code. Please check and try again.']);
        }

        if (now()->isAfter($pending->expires_at)) {
            return back()->withErrors(['code' => 'This code has expired. Please start registration again.']);
        }

        $user = User::create([
            'first_name' => $pending->first_name,
            'last_name'  => $pending->last_name,
            'email'      => $pending->email,
            'phone'      => $pending->phone,
            'password'   => $pending->password_hash,
        ]);

        DB::table('su_pending_users')->where('id', $pending->id)->delete();

        $request->session()->forget('registration_email');

        event(new Registered($user));

        Auth::login($user);

        return redirect()->route('client.dashboard');
    }
}
