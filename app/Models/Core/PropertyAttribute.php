<?php

/* -------------------
   PropertyAttribute model mapped to su_property_attributes. Free form
   key and value pairs attached to a listing, for example title_deed,
   tenure or plot_size, shown on the property detail page as a
   specification table.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class PropertyAttribute extends Model
{
    protected $table = 'su_property_attributes';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'display_order' => 'integer',
        ];
    }

    // --------------- Relationship: Property ---------------
    public function property()
    {
        return $this->belongsTo(Property::class, 'property_id');
    }

    // --------------- Human friendly label for the attribute key ---------------
    public function getLabelAttribute(): string
    {
        return ucwords(str_replace('_', ' ', (string) $this->attribute_key));
    }
}
