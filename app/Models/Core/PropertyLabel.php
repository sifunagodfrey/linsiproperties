<?php

/* -------------------
   PropertyLabel model mapped to su_property_labels. Small coloured
   badges shown on listing cards such as Featured, Hot Offer, New
   Listing, Price Reduced or Just Sold.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class PropertyLabel extends Model
{
    protected $table = 'su_property_labels';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'is_active'  => 'boolean',
            'created_at' => 'datetime',
        ];
    }

    // --------------- Scope: active labels only ---------------
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }
}
