<?php

/* -------------------
   PropertyFeature model mapped to su_property_features. Amenities and
   selling points that can be attached to a property, for example
   Swimming Pool, Borehole, Solar Power or Gated Community. Linked to
   properties through the su_property_feature_map pivot table.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class PropertyFeature extends Model
{
    protected $table = 'su_property_features';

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

    // --------------- Relationship: Properties carrying this feature ---------------
    public function properties()
    {
        return $this->belongsToMany(
            Property::class,
            'su_property_feature_map',
            'feature_id',
            'property_id'
        );
    }

    // --------------- Scope: active features in display order ---------------
    public function scopeActiveOrdered($query)
    {
        return $query->where('is_active', true)->orderBy('display_order')->orderBy('name');
    }
}
