<?php

/* -------------------
   Admin email service. Sends admin login verification codes, password
   reset codes and account notice emails through Brevo, using the API
   credentials stored in su_brevo_settings rather than the .env file.
------------------- */

namespace App\Services;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class AdminEmailService
{
    // ---------------
    // Load Brevo credentials from DB - NOT from .env
    // ---------------
    protected function brevo(): ?object
    {
        return DB::table('su_brevo_settings')->orderBy('id', 'desc')->first();
    }

    // ---------------
    // Send via Brevo transactional API
    // ---------------
    protected function send(object $brevo, string $toEmail, string $toName,
                            string $subject, string $view, array $data): void
    {
        $html = view($view, $data)->render();

        $response = Http::withHeaders(['api-key' => $brevo->api_key])
            ->post('https://api.brevo.com/v3/smtp/email', [
                'sender'      => ['name' => $brevo->sender_name, 'email' => $brevo->sender_email],
                'to'          => [['email' => $toEmail, 'name' => $toName]],
                'subject'     => $subject,
                'htmlContent' => $html,
            ]);

        if ($response->failed()) {
                $fullError = $response->json();

            Log::error('Brevo raw error', $fullError);
            $message = $response->json('message') ?? $response->body();

            // ---------------
            // Surface Brevo's IP whitelist error with the exact IP to add
            // ---------------
            if (preg_match('/IP address ([\d.]+)/', $message, $matches)) {
                $message = 'Unrecognised IP address: ' . $matches[1] . '. Add it at https://app.brevo.com/security/authorised_ips';
            }

            Log::warning('Brevo email send failed (admin)', [
                'to'     => $toEmail,
                'status' => $response->status(),
                'body'   => $response->body(),
            ]);
            throw new \RuntimeException('Brevo: ' . $message);
        }
    }

    // ---------------
    // Admin forgot password: send OTP reset code to the admin user
    // ---------------
    public function sendPasswordResetOtp(object $user, int $otp): void
    {
        $brevo = $this->brevo();

        if (!$brevo?->api_key) {
            Log::warning('AdminEmailService: no Brevo settings found in su_brevo_settings.');
            throw new \RuntimeException('Email service is not configured. Please add Brevo credentials in Settings.');
        }

        $this->send(
            $brevo,
            $user->email,
            $user->first_name,
            'Linsi Properties Admin Panel - Password Reset Code',
            'emails.system.admin_forgot_password',
            ['user' => $user, 'otp' => $otp]
        );
    }

    // ---------------
    // Admin login 2FA: send verification code to the admin user
    // ---------------
    public function sendLoginOtp(object $user, int $otp): void
    {
        $brevo = $this->brevo();

        if (!$brevo?->api_key) {
            Log::warning('AdminEmailService: no Brevo settings found in su_brevo_settings.');
            throw new \RuntimeException('Email service is not configured. Please add Brevo credentials in Settings.');
        }

        $this->send(
            $brevo,
            $user->email,
            $user->first_name,
            'Linsi Properties Admin Verification Code',
            'emails.system.admin_login_2fa',
            ['user' => $user, 'otp' => $otp]
        );
    }

    /**
     * Send email to system user when account is created (includes plain password)
     */
    public function sendUserCreatedEmail(object $user, string $plainPassword): void
    {
        $brevo = $this->brevo();

        if (!$brevo?->api_key) {
            Log::warning('AdminEmailService: no Brevo settings - cannot send user creation email.');
            return; // or throw exception, but we'll silently fail to avoid breaking the UI
        }

        $this->send(
            $brevo,
            $user->email,
            $user->first_name,
            'Welcome to Linsi Properties Admin Panel - Your Account Details',
            'emails.system.user_created',
            ['user' => $user, 'password' => $plainPassword]
        );
    }

   /**
     * Send email to system user when account is updated - include list of changes
     */
    public function sendUserUpdatedEmail(object $user, array $changes): void
    {
        $brevo = $this->brevo();

        if (!$brevo?->api_key) {
            Log::warning('AdminEmailService: no Brevo settings - cannot send user update email.');
            return;
        }

        $this->send(
            $brevo,
            $user->email,
            $user->first_name,
            'Your Linsi Properties Account Has Been Updated',
            'emails.system.user_updated',
            ['user' => $user, 'changes' => $changes]
        );
    }

    /**
     * Send email to system user when account is deleted (soft delete)
     */
    public function sendUserDeletedEmail(object $user): void
    {
        $brevo = $this->brevo();

        if (!$brevo?->api_key) {
            Log::warning('AdminEmailService: no Brevo settings - cannot send user deletion email.');
            return;
        }

        $this->send(
            $brevo,
            $user->email,
            $user->first_name,
            'Your Linsi Properties Admin Account Has Been Deleted',
            'emails.system.user_deleted',
            ['user' => $user]
        );
    }
}
