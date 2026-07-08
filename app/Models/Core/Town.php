<?php

/* -------------------
   Town model mapped to su_towns. Towns sit within a county and form
   the main location landing pages for the site, for example Ongata
   Rongai, Ngong, Kiserian and Kitengela within Kajiado.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class Town extends Model
{
    protected $table = 'su_towns';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'is_active' => 'boolean',
        ];
    }

    // --------------- Relationship: County ---------------
    public function county()
    {
        return $this->belongsTo(County::class, 'county_id');
    }

    // --------------- Relationship: Areas ---------------
    public function areas()
    {
        return $this->hasMany(Area::class, 'town_id')->orderBy('name');
    }

    // --------------- Relationship: Property Locations within this town ---------------
    public function propertyLocations()
    {
        return $this->hasMany(PropertyLocation::class, 'town_id');
    }

    // --------------- Count of currently published properties in this town ---------------
    public function getActivePropertyCountAttribute(): int
    {
        return Property::active()
            ->whereHas('location', fn ($q) => $q->where('town_id', $this->id))
            ->count();
    }
}
