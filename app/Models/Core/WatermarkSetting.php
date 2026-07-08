<?php

/* -------------------
   WatermarkSetting model mapped to su_watermark_settings. Controls
   how the site stamps its logo or text over uploaded property
   photos before they are published.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class WatermarkSetting extends Model
{
    protected $table = 'su_watermark_settings';

    const CREATED_AT = null;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'opacity'    => 'float',
            'scale_pct'  => 'integer',
            'is_active'  => 'boolean',
            'updated_at' => 'datetime',
        ];
    }

    // --------------- Active configuration, falling back to sensible defaults ---------------
    public static function current(): self
    {
        return static::where('is_active', true)->orderByDesc('id')->first()
            ?? new self([
                'position'  => 'bottom_right',
                'opacity'   => 0.5,
                'scale_pct' => 20,
                'is_active' => false,
            ]);
    }
}
