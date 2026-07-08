<?php

/* -------------------
   Setting model mapped to su_settings. Key-value store for site-wide
   configuration such as contact details, social media links and the
   referral program options. Includes cached helpers for reads.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Cache;

class Setting extends Model
{
    protected $table = 'su_settings';

    public $timestamps = false;

    protected $fillable = [
        'setting_key',
        'setting_value',
        'description',
    ];

    // ---------------
    // Read one setting value (cached)
    // ---------------
    public static function get(string $key, ?string $default = null): ?string
    {
        $all = static::allCached();

        return array_key_exists($key, $all) && $all[$key] !== '' ? $all[$key] : $default;
    }

    // ---------------
    // Write one setting value and refresh the cache
    // ---------------
    public static function put(string $key, ?string $value, ?string $description = null): void
    {
        static::updateOrCreate(
            ['setting_key' => $key],
            ['setting_value' => $value ?? ''] + ($description ? ['description' => $description] : [])
        );

        Cache::forget('site_settings_all');
    }

    // ---------------
    // All settings as [key => value], cached for 10 minutes
    // ---------------
    public static function allCached(): array
    {
        return Cache::remember('site_settings_all', 600, function () {
            return static::pluck('setting_value', 'setting_key')->toArray();
        });
    }

    // ---------------
    // Public site contact and social values with safe fallbacks,
    // shared with every frontend view by the view composer.
    // ---------------
    public static function siteContact(): array
    {
        $all = static::allCached();

        $value = fn (string $key) => isset($all[$key]) && trim((string) $all[$key]) !== ''
            ? trim((string) $all[$key])
            : null;

        $whatsappDigits = preg_replace('/\D+/', '', (string) ($value('contact_whatsapp') ?? ''));

        return [
            'email'        => $value('contact_email'),
            'phone'        => $value('contact_phone'),
            'phone_href'   => 'tel:' . preg_replace('/[^0-9+]/', '', (string) ($value('contact_phone') ?? '')),
            'whatsapp'     => $whatsappDigits ?: null,
            'whatsapp_url' => $whatsappDigits ? 'https://wa.me/' . $whatsappDigits : null,
            'address'      => $value('contact_address'),
            'socials'      => array_filter([
                'facebook'  => $value('social_facebook'),
                'instagram' => $value('social_instagram'),
                'twitter'   => $value('social_twitter'),
                'tiktok'    => $value('social_tiktok'),
                'youtube'   => $value('social_youtube'),
                'linkedin'  => $value('social_linkedin'),
            ]),
        ];
    }
}
