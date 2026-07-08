<?php

/* -------------------
   AvailabilityRule model mapped to su_availability_rules. The weekly
   visiting hours an agent accepts property viewing requests, one row
   per day of the week.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class AvailabilityRule extends Model
{
    protected $table = 'su_availability_rules';

    public $timestamps = false;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'day_of_week'  => 'integer',
            'is_available' => 'boolean',
        ];
    }

    // --------------- Relationship: Agent ---------------
    public function agent()
    {
        return $this->belongsTo(\App\Models\User::class, 'agent_id');
    }
}
