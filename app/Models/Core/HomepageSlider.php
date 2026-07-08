<?php

/* -------------------
   HomepageSlider model mapped to su_homepage_sliders. The rotating
   hero banners on the homepage, each with its own headline, image
   and call to action button.
------------------- */

namespace App\Models\Core;

use Illuminate\Database\Eloquent\Model;

class HomepageSlider extends Model
{
    protected $table = 'su_homepage_sliders';

    const UPDATED_AT = null;

    protected $guarded = [];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'is_active'  => 'boolean',
            'position'   => 'integer',
            'created_at' => 'datetime',
        ];
    }

    // --------------- Scope: active slides in display order ---------------
    public function scopeActiveOrdered($query)
    {
        return $query->where('is_active', true)->orderBy('position')->orderBy('id');
    }

    // --------------- Resolved public image URL ---------------
    public function getImageUrlAttribute(): string
    {
        $img = (string) $this->image;

        if (str_starts_with($img, 'http')) {
            return $img;
        }

        if (str_starts_with($img, 'uploads/') || str_starts_with($img, 'storage/')) {
            return asset($img);
        }

        return url('public/images/' . $img);
    }
}
