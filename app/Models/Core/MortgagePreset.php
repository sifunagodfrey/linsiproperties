<?php

/* -------------------
   MortgagePreset model mapped to su_mortgage_presets. Interest rate
   and term combinations offered as quick options on the mortgage
   calculator page.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class MortgagePreset extends Model
{
    protected $table = 'su_mortgage_presets';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'interest_rate_pct' => 'float',
            'term_years'        => 'integer',
            'down_payment_pct'  => 'float',
            'is_default'        => 'boolean',
            'is_active'         => 'boolean',
        ];
    }

    // --------------- Scope: active presets ---------------
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }
}
