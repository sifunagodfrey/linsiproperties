<?php

/* -------------------
   Admin settings controller. A single screen for the site identity,
   public contact details, social links, mortgage calculator defaults
   and the outgoing email (Brevo) credentials. All values are stored
   in su_settings, su_email_settings and su_brevo_settings.
------------------- */

namespace App\Http\Controllers\Manage;

use App\Http\Controllers\Controller;
use App\Models\Core\Setting;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\DB;
use Illuminate\View\View;

class SettingsController extends Controller
{
    // ---------------
    // Settings keys managed on this screen
    // ---------------
    private const KEYS = [
        'site_name',
        'contact_email',
        'contact_phone',
        'contact_whatsapp',
        'contact_address',
        'social_facebook',
        'social_instagram',
        'social_twitter',
        'social_tiktok',
        'social_youtube',
        'social_linkedin',
        'mortgage_default_rate',
        'mortgage_default_term',
        'mortgage_default_down_payment',
        'currency_symbol',
    ];

    public function index(): View
    {
        $settings = Setting::whereIn('setting_key', self::KEYS)
            ->pluck('setting_value', 'setting_key')
            ->toArray();

        $email = DB::table('su_email_settings')->first();
        $brevo = DB::table('su_brevo_settings')->orderByDesc('id')->first();

        return view('manage.settings.index', compact('settings', 'email', 'brevo'));
    }

    public function update(Request $request): RedirectResponse
    {
        $request->validate([
            'site_name'                     => 'nullable|string|max:150',
            'contact_email'                 => 'nullable|email|max:150',
            'contact_phone'                 => 'nullable|string|max:30',
            'contact_whatsapp'              => 'nullable|string|max:30',
            'contact_address'               => 'nullable|string|max:255',
            'social_facebook'               => 'nullable|string|max:255',
            'social_instagram'              => 'nullable|string|max:255',
            'social_twitter'                => 'nullable|string|max:255',
            'social_tiktok'                 => 'nullable|string|max:255',
            'social_youtube'                => 'nullable|string|max:255',
            'social_linkedin'               => 'nullable|string|max:255',
            'mortgage_default_rate'         => 'nullable|numeric|min:0|max:100',
            'mortgage_default_term'         => 'nullable|integer|min:1|max:40',
            'mortgage_default_down_payment' => 'nullable|numeric|min:0|max:100',
            'currency_symbol'               => 'nullable|string|max:10',
        ]);

        foreach (self::KEYS as $key) {
            Setting::put($key, (string) $request->input($key, ''));
        }

        Cache::forget('site_settings_all');

        return back()->with('success', 'Settings saved.');
    }

    // ---------------
    // Save outgoing email (SMTP + Brevo API) credentials
    // ---------------
    public function updateEmail(Request $request): RedirectResponse
    {
        $request->validate([
            'mail_host'         => 'nullable|string|max:150',
            'mail_port'         => 'nullable|integer',
            'mail_username'     => 'nullable|string|max:150',
            'mail_password'     => 'nullable|string|max:255',
            'mail_encryption'   => 'nullable|string|max:10',
            'mail_from_address' => 'nullable|email|max:150',
            'mail_from_name'    => 'nullable|string|max:150',
            'brevo_sender_name' => 'nullable|string|max:100',
            'brevo_sender_email'=> 'nullable|email|max:150',
            'brevo_api_key'     => 'nullable|string',
        ]);

        // ---------------
        // SMTP row in su_email_settings (single row, id 1)
        // ---------------
        DB::table('su_email_settings')->updateOrInsert(
            ['id' => 1],
            [
                'mail_driver'       => 'smtp',
                'mail_host'         => $request->input('mail_host'),
                'mail_port'         => $request->input('mail_port'),
                'mail_username'     => $request->input('mail_username'),
                'mail_password'     => $request->input('mail_password'),
                'mail_encryption'   => $request->input('mail_encryption'),
                'mail_from_address' => $request->input('mail_from_address'),
                'mail_from_name'    => $request->input('mail_from_name'),
                'updated_at'        => now(),
            ]
        );

        // ---------------
        // Brevo API row in su_brevo_settings, only updated when an API
        // key is provided so it is not wiped by an empty submit.
        // ---------------
        if ($request->filled('brevo_api_key') || $request->filled('brevo_sender_email')) {
            $existing = DB::table('su_brevo_settings')->orderByDesc('id')->first();

            $values = [
                'sender_name'  => $request->input('brevo_sender_name', $existing->sender_name ?? 'Linsi Properties'),
                'sender_email' => $request->input('brevo_sender_email', $existing->sender_email ?? ''),
                'api_key'      => $request->input('brevo_api_key', $existing->api_key ?? ''),
            ];

            if ($existing) {
                DB::table('su_brevo_settings')->where('id', $existing->id)->update($values);
            } else {
                DB::table('su_brevo_settings')->insert($values + ['created_at' => now()]);
            }
        }

        return back()->with('success', 'Email settings saved.');
    }
}
