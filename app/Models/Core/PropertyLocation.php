<?php

/* -------------------
   PropertyLocation model mapped to su_property_locations. Stores
   where a listing sits: county, town, optional area, a free text
   address line and optional map coordinates. Each property has
   exactly one location row.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class PropertyLocation extends Model
{
    protected $table = 'su_property_locations';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'latitude'            => 'float',
            'longitude'           => 'float',
            'map_zoom'            => 'integer',
            'hide_exact_location' => 'boolean',
        ];
    }

    // --------------- Relationship: Property ---------------
    public function property()
    {
        return $this->belongsTo(Property::class, 'property_id');
    }

    // --------------- Relationship: County ---------------
    public function county()
    {
        return $this->belongsTo(County::class, 'county_id');
    }

    // --------------- Relationship: Town ---------------
    public function town()
    {
        return $this->belongsTo(Town::class, 'town_id');
    }

    // --------------- Relationship: Area ---------------
    public function area()
    {
        return $this->belongsTo(Area::class, 'area_id');
    }

    // --------------- Short display string, for example "Ngong, Kajiado" ---------------
    public function getDisplayLabelAttribute(): string
    {
        $parts = array_filter([
            $this->area?->name,
            $this->town?->name,
            $this->county?->name,
        ]);

        return implode(', ', $parts);
    }

    // --------------- Whether map coordinates are available and allowed to show ---------------
    public function hasMapCoordinates(): bool
    {
        return ! $this->hide_exact_location
            && $this->latitude !== null
            && $this->longitude !== null;
    }
}
