<?php

/* -------------------
   AvailabilityBlockedDate model mapped to su_availability_blocked_dates.
   Specific dates an agent has marked as unavailable for property
   viewings, for example public holidays or personal leave.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class AvailabilityBlockedDate extends Model
{
    protected $table = 'su_availability_blocked_dates';

    const UPDATED_AT = null;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'blocked_date' => 'date',
            'created_at'   => 'datetime',
        ];
    }

    // --------------- Relationship: Agent ---------------
    public function agent()
    {
        return $this->belongsTo(\App\Models\User::class, 'agent_id');
    }
}
