<?php

/* -------------------
   AgentProfile model mapped to su_agent_profiles. The public facing
   profile for a staff member or agent: display name, photo, bio,
   contact details and social links. Always tied one to one with a
   row in su_users.
------------------- */

namespace App\Models\Core;

use App\Models\User;
use Illuminate\Database\Eloquent\Model;

class AgentProfile extends Model
{
    protected $table = 'su_agent_profiles';

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'years_experience' => 'integer',
            'verified_at'       => 'datetime',
            'is_active'         => 'boolean',
            'created_at'        => 'datetime',
            'updated_at'        => 'datetime',
        ];
    }

    // --------------- Relationship: User account ---------------
    public function user()
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    // --------------- Relationship: Availability rules (weekly schedule) ---------------
    public function availabilityRules()
    {
        return $this->hasMany(\App\Models\Core\AvailabilityRule::class, 'agent_id', 'user_id');
    }

    // --------------- Relationship: Blocked dates ---------------
    public function blockedDates()
    {
        return $this->hasMany(\App\Models\Core\AvailabilityBlockedDate::class, 'agent_id', 'user_id');
    }

    // --------------- Listings published by this agent ---------------
    public function properties()
    {
        return $this->hasMany(Property::class, 'agent_id', 'user_id');
    }

    // --------------- Scope: active, verified profiles ---------------
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    // --------------- Resolved public photo URL ---------------
    public function getPhotoUrlAttribute(): string
    {
        if (! $this->profile_photo) {
            return asset('images/agent-placeholder.svg');
        }

        if (str_starts_with((string) $this->profile_photo, 'http')) {
            return $this->profile_photo;
        }

        return asset(ltrim((string) $this->profile_photo, '/'));
    }

    // --------------- WhatsApp link, built from the public WhatsApp number ---------------
    public function getWhatsappUrlAttribute(): ?string
    {
        $digits = preg_replace('/\D+/', '', (string) $this->whatsapp);

        return $digits ? 'https://wa.me/' . $digits : null;
    }
}
