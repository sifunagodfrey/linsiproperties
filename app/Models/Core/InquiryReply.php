<?php

/* -------------------
   InquiryReply model mapped to su_inquiry_replies. A single message
   in an inquiry thread, sent by an admin or agent back to the
   visitor who raised the inquiry.
------------------- */

namespace App\Models\Core;

use App\Models\User;
use Illuminate\Database\Eloquent\Model;

class InquiryReply extends Model
{
    protected $table = 'su_inquiry_replies';

    const UPDATED_AT = null;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'created_at' => 'datetime',
        ];
    }

    // --------------- Relationship: Parent Inquiry ---------------
    public function inquiry()
    {
        return $this->belongsTo(PropertyInquiry::class, 'inquiry_id');
    }

    // --------------- Relationship: Sender (admin or agent) ---------------
    public function sender()
    {
        return $this->belongsTo(User::class, 'sender_id');
    }
}
