<?php

/* -------------------
   PropertySubcategory model mapped to su_property_subcategories. Finer
   grained listing types within a category, for example 2 Bedroom
   Apartment under Apartment, or Bungalow under House.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class PropertySubcategory extends Model
{
    protected $table = 'su_property_subcategories';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'display_order' => 'integer',
            'is_active'     => 'boolean',
        ];
    }

    // --------------- Relationship: Parent Category ---------------
    public function category()
    {
        return $this->belongsTo(PropertyCategory::class, 'category_id');
    }

    // --------------- Relationship: Properties ---------------
    public function properties()
    {
        return $this->hasMany(Property::class, 'subcategory_id');
    }

    // --------------- Scope: active subcategories in display order ---------------
    public function scopeActiveOrdered($query)
    {
        return $query->where('is_active', true)->orderBy('display_order')->orderBy('name');
    }
}
