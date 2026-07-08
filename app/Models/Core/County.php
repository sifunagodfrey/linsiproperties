<?php

/* -------------------
   County model mapped to su_counties. Seeded with all 47 Kenyan
   counties. Kajiado is the primary county for this site since Ongata
   Rongai, Ngong, Kiserian and Kitengela all fall within it.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class County extends Model
{
    protected $table = 'su_counties';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'is_active' => 'boolean',
        ];
    }

    // --------------- Relationship: Towns ---------------
    public function towns()
    {
        return $this->hasMany(Town::class, 'county_id')->orderBy('name');
    }

    // --------------- Scope: counties that have at least one town with a published property ---------------
    public function scopeWithListings($query)
    {
        return $query->whereIn('id', function ($q) {
            $q->select('county_id')->from('su_property_locations');
        });
    }
}
