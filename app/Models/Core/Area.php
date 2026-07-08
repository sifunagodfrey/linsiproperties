<?php

/* -------------------
   Area model mapped to su_areas. Smaller neighbourhoods within a
   town, used for more precise location tagging on a listing when one
   has been recorded.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class Area extends Model
{
    protected $table = 'su_areas';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'is_active' => 'boolean',
        ];
    }

    // --------------- Relationship: Town ---------------
    public function town()
    {
        return $this->belongsTo(Town::class, 'town_id');
    }
}
