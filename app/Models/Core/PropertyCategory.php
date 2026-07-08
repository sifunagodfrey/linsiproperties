<?php

/* -------------------
   PropertyCategory model mapped to su_property_categories. Top-level
   listing categories such as Land, Apartment, House, Townhouse,
   Commercial, Warehouse and Project. Each category can have many
   subcategories and many properties.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class PropertyCategory extends Model
{
    protected $table = 'su_property_categories';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'display_order' => 'integer',
            'is_active'     => 'boolean',
            'created_at'    => 'datetime',
        ];
    }

    // --------------- Relationship: Subcategories ---------------
    public function subcategories()
    {
        return $this->hasMany(PropertySubcategory::class, 'category_id')
            ->orderBy('display_order')
            ->orderBy('name');
    }

    // --------------- Relationship: Properties ---------------
    public function properties()
    {
        return $this->hasMany(Property::class, 'category_id');
    }

    // --------------- Scope: active categories in display order ---------------
    public function scopeActiveOrdered($query)
    {
        return $query->where('is_active', true)->orderBy('display_order')->orderBy('name');
    }

    // --------------- Count of currently published properties ---------------
    public function getActivePropertyCountAttribute(): int
    {
        return $this->properties()->where('status', 'active')->count();
    }
}
