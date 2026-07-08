<?php

/* -------------------
   PropertyInquiry model mapped to su_property_inquiries. Every lead
   captured from a property page: a general question or a schedule a
   visit request. Always tied to the property and the agent who
   listed it.
------------------- */

namespace App\Models\Core;

use App\Models\User;
use Illuminate\Database\Eloquent\Model;

class PropertyInquiry extends Model
{
    protected $table = 'su_property_inquiries';

    const UPDATED_AT = null;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'is_read'    => 'boolean',
            'created_at' => 'datetime',
        ];
    }

    // --------------- Relationship: Property ---------------
    public function property()
    {
        return $this->belongsTo(Property::class, 'property_id');
    }

    // --------------- Relationship: Agent who listed the property ---------------
    public function agent()
    {
        return $this->belongsTo(User::class, 'agent_id');
    }

    // --------------- Relationship: Logged in sender, when applicable ---------------
    public function user()
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    // --------------- Relationship: Replies on this inquiry thread ---------------
    public function replies()
    {
        return $this->hasMany(InquiryReply::class, 'inquiry_id')->orderBy('created_at');
    }

    // --------------- Relationship: Visit booking created from this inquiry ---------------
    public function visitBooking()
    {
        return $this->hasOne(VisitBooking::class, 'inquiry_id');
    }

    // --------------- Scope: inquiries belonging to a given user ---------------
    public function scopeForUser($query, int $userId)
    {
        return $query->where('user_id', $userId);
    }
}
