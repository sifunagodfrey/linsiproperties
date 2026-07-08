<?php

/* -------------------
   PropertyImage model mapped to su_property_images. Stores every
   photo uploaded for a listing, including the original file and an
   optional watermarked version that is served to the public.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class PropertyImage extends Model
{
    protected $table = 'su_property_images';

    const UPDATED_AT = null;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'file_size_bytes' => 'integer',
            'width'           => 'integer',
            'height'          => 'integer',
            'is_cover'        => 'boolean',
            'display_order'   => 'integer',
            'created_at'      => 'datetime',
        ];
    }

    // --------------- Relationship: Property ---------------
    public function property()
    {
        return $this->belongsTo(Property::class, 'property_id');
    }

    // --------------- Scope: cover image first ---------------
    public function scopeOrdered($query)
    {
        return $query->orderByDesc('is_cover')->orderBy('display_order')->orderBy('id');
    }

    // --------------- Resolved public image URL ---------------
    // Prefers the watermarked copy when one exists, since that is the
    // version meant to be shown publicly.
    public function getUrlAttribute(): string
    {
        $path = $this->watermarked_path ?: $this->file_path;

        if (! $path) {
            return asset('images/property-placeholder.svg');
        }

        if (str_starts_with((string) $path, 'http')) {
            return $path;
        }

        return asset(ltrim((string) $path, '/'));
    }
}
