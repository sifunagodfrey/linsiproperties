<?php

/* -------------------
   PropertyMailService. Sends every transactional email the public
   site triggers: inquiry confirmations to visitors, new lead alerts
   to agents, visit booking confirmations and general contact form
   notifications. Uses the Brevo transactional API with credentials
   stored in su_brevo_settings, the same pattern used elsewhere in
   this project.
------------------- */

namespace App\Services;

use App\Models\Core\PropertyInquiry;
use App\Models\Core\VisitBooking;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class PropertyMailService
{
    // ---------------
    // Load Brevo credentials from su_brevo_settings
    // ---------------
    protected function brevo(): ?object
    {
        return DB::table('su_brevo_settings')->orderBy('id', 'desc')->first();
    }

    // ---------------
    // Send one email via the Brevo transactional API. Failures are
    // logged and swallowed so a slow or misconfigured mail provider
    // never breaks the page the visitor is on.
    // ---------------
    protected function send(string $toEmail, string $toName, string $subject, string $view, array $data): void
    {
        $brevo = $this->brevo();

        if (! $brevo?->api_key || ! $toEmail) {
            Log::warning('PropertyMailService: no Brevo settings or recipient, email skipped.', ['to' => $toEmail]);
            return;
        }

        try {
            $html = view($view, $data)->render();

            $response = Http::withHeaders(['api-key' => $brevo->api_key])
                ->post('https://api.brevo.com/v3/smtp/email', [
                    'sender'      => [
                        'name'  => $brevo->sender_name,
                        'email' => $brevo->sender_email,
                    ],
                    'to'          => [['email' => $toEmail, 'name' => $toName ?: $toEmail]],
                    'subject'     => $subject,
                    'htmlContent' => $html,
                ]);

            if ($response->failed()) {
                Log::warning('PropertyMailService: Brevo send failed', [
                    'to'     => $toEmail,
                    'status' => $response->status(),
                    'body'   => $response->body(),
                ]);
            }
        } catch (\Throwable $e) {
            Log::warning('PropertyMailService: email send threw an exception', [
                'to'    => $toEmail,
                'error' => $e->getMessage(),
            ]);
        }
    }

    // ---------------
    // Confirmation to the visitor who submitted a property inquiry
    // ---------------
    public function sendInquiryConfirmation(PropertyInquiry $inquiry): void
    {
        $this->send(
            $inquiry->sender_email,
            $inquiry->sender_name,
            'We received your message - ' . config('app.name'),
            'emails.system.inquiry_confirmation',
            ['inquiry' => $inquiry]
        );
    }

    // ---------------
    // New lead alert to the agent who listed the property
    // ---------------
    public function sendAgentInquiryAlert(PropertyInquiry $inquiry): void
    {
        $agent = $inquiry->agent;

        if (! $agent?->email) {
            return;
        }

        $this->send(
            $agent->email,
            $agent->name,
            'New inquiry on ' . $inquiry->property?->title,
            'emails.system.agent_inquiry_alert',
            ['inquiry' => $inquiry]
        );
    }

    // ---------------
    // Confirmation to the visitor that a visit request was received
    // ---------------
    public function sendVisitBookingConfirmation(VisitBooking $booking): void
    {
        $this->send(
            $booking->visitor_email,
            $booking->visitor_name,
            'Your visit request - ' . config('app.name'),
            'emails.system.visit_booking_confirmation',
            ['booking' => $booking]
        );
    }

    // ---------------
    // General contact page submission, forwarded to the site mailbox
    // and confirmed back to the sender. No database write since this
    // form is not tied to a property.
    // ---------------
    public function sendContactNotification(string $name, string $email, ?string $phone, string $message): void
    {
        $adminEmail = \App\Models\Core\Setting::get('contact_email');

        if ($adminEmail) {
            $this->send(
                $adminEmail,
                config('app.name'),
                'Website contact form: ' . $name,
                'emails.system.contact_notification',
                ['name' => $name, 'email' => $email, 'phone' => $phone, 'message' => $message]
            );
        }

        $this->send(
            $email,
            $name,
            'We received your message - ' . config('app.name'),
            'emails.system.contact_confirmation',
            ['name' => $name]
        );
    }
}
