<?php

/* -------------------
   VisitBooking model mapped to su_visit_bookings. A scheduled
   property viewing requested through the schedule a visit form,
   carrying its own confirmation workflow separate from the inquiry
   it originated from.
------------------- */

namespace App\Models\Core;

use App\Models\User;
use Illuminate\Database\Eloquent\Model;

class VisitBooking extends Model
{
    protected $table = 'su_visit_bookings';

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'visit_date'   => 'date',
            'confirmed_at' => 'datetime',
            'created_at'   => 'datetime',
            'updated_at'   => 'datetime',
        ];
    }

    // --------------- Relationship: Source inquiry ---------------
    public function inquiry()
    {
        return $this->belongsTo(PropertyInquiry::class, 'inquiry_id');
    }

    // --------------- Relationship: Property ---------------
    public function property()
    {
        return $this->belongsTo(Property::class, 'property_id');
    }

    // --------------- Relationship: Agent ---------------
    public function agent()
    {
        return $this->belongsTo(User::class, 'agent_id');
    }

    // --------------- Scope: bookings belonging to a given user, via the inquiry ---------------
    public function scopeForUser($query, int $userId)
    {
        return $query->whereHas('inquiry', fn ($q) => $q->where('user_id', $userId));
    }

    // --------------- Human friendly status label ---------------
    public function getStatusLabelAttribute(): string
    {
        return match ($this->status) {
            'pending'   => 'Awaiting confirmation',
            'confirmed' => 'Confirmed',
            'rejected'  => 'Not available',
            'cancelled' => 'Cancelled',
            'completed' => 'Completed',
            default     => ucfirst((string) $this->status),
        };
    }
}
