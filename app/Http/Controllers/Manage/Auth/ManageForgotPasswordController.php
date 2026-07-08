<?php

/* -------------------
   Admin forgot password controller. A three step, OTP based reset
   flow for staff accounts: request a code by email, verify the code,
   then set a new password. Mirrors the OTP pattern already used by
   AdminLoginController's two factor step.
------------------- */

namespace App\Http\Controllers\Manage\Auth;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Services\AdminEmailService;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\View\View;

class ManageForgotPasswordController extends Controller
{
    // ---------------
    // Step 1: show the "enter your email" form
    // ---------------
    public function showRequest(): View
    {
        return view('manage.auth.forgot-password');
    }

    // ---------------
    // Step 1 submit: generate and email a reset code
    // ---------------
    public function sendCode(Request $request): RedirectResponse
    {
        $request->validate([
            'email' => 'required|email',
        ]);

        $user = User::where('email', $request->email)->with('role')->first();

        $genericMessage = 'If that email belongs to an admin account, a reset code has been sent to it.';

        // Do not reveal whether the email exists or is staff - same
        // response either way, only the flow behind it differs.
        if (!$user || !in_array($user->role?->slug, ['super_admin', 'admin', 'agent'], true)) {
            return redirect()->route('manage.auth.forgot-password')->with('success', $genericMessage);
        }

        $otp       = random_int(100000, 999999);
        $expiresAt = now()->addMinutes(15)->format('Y-m-d H:i:s');

        DB::table('su_users')
            ->where('id', $user->id)
            ->update(['password_reset_code' => $otp, 'password_reset_expires_at' => $expiresAt]);

        try {
            (new AdminEmailService())->sendPasswordResetOtp($user, $otp);
        } catch (\Throwable $e) {
            DB::table('su_users')
                ->where('id', $user->id)
                ->update(['password_reset_code' => null, 'password_reset_expires_at' => null]);

            return back()->withErrors(['email' => 'Failed to send reset code: ' . $e->getMessage()]);
        }

        $request->session()->put('admin_reset_email', $user->email);

        return redirect()->route('manage.auth.forgot-password.verify')->with('success', $genericMessage);
    }

    // ---------------
    // Step 2: show the "enter the code" form
    // ---------------
    public function showVerify(Request $request): View|RedirectResponse
    {
        if (!$request->session()->has('admin_reset_email')) {
            return redirect()->route('manage.auth.forgot-password');
        }

        $email = $request->session()->get('admin_reset_email');

        return view('manage.auth.forgot-password-verify', compact('email'));
    }

    // ---------------
    // Step 2 submit: verify the code, then allow step 3
    // ---------------
    public function verifyCode(Request $request): RedirectResponse
    {
        $request->validate([
            'code' => 'required|digits:6',
        ]);

        $email = $request->session()->get('admin_reset_email');

        if (!$email) {
            return redirect()->route('manage.auth.forgot-password');
        }

        $record = DB::table('su_users')
            ->where('email', $email)
            ->select('id', 'password_reset_code', 'password_reset_expires_at')
            ->first();

        $codeMatch  = $record && (string) $record->password_reset_code === $request->code;
        $notExpired = $record?->password_reset_expires_at && now()->lte($record->password_reset_expires_at);

        if (!$codeMatch || !$notExpired) {
            return back()->withErrors(['code' => 'Invalid or expired reset code.']);
        }

        $request->session()->put('admin_reset_verified', true);

        return redirect()->route('manage.auth.forgot-password.reset');
    }

    // ---------------
    // Step 3: show the "set a new password" form
    // ---------------
    public function showReset(Request $request): View|RedirectResponse
    {
        if (!$request->session()->get('admin_reset_verified') || !$request->session()->has('admin_reset_email')) {
            return redirect()->route('manage.auth.forgot-password');
        }

        return view('manage.auth.forgot-password-reset');
    }

    // ---------------
    // Step 3 submit: update the password and clear the reset code
    // ---------------
    public function resetPassword(Request $request): RedirectResponse
    {
        if (!$request->session()->get('admin_reset_verified') || !$request->session()->has('admin_reset_email')) {
            return redirect()->route('manage.auth.forgot-password');
        }

        $request->validate([
            'password' => 'required|string|min:8|confirmed',
        ]);

        $email = $request->session()->get('admin_reset_email');

        DB::table('su_users')
            ->where('email', $email)
            ->update([
                'password'                  => Hash::make($request->password),
                'password_reset_code'       => null,
                'password_reset_expires_at' => null,
            ]);

        $request->session()->forget(['admin_reset_email', 'admin_reset_verified']);

        return redirect()->route('manage.auth.login')->with('success', 'Password reset. You can now sign in.');
    }
}
