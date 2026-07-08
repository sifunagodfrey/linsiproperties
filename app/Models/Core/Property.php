<?php

/* -------------------
   Property model mapped to su_properties. The central listing record:
   pricing, size, room counts, status and every relationship needed to
   render a listing card or a full property page, including images,
   location, features, attributes and the agent who owns the listing.
------------------- */

namespace App\Models\Core;

use App\Models\User;
use Illuminate\Database\Eloquent\Model;

class Property extends Model
{
    protected $table = 'su_properties';

    protected $fillable = [
        'agent_id',
        'category_id',
        'subcategory_id',
        'label_id',
        'listing_type',
        'title',
        'slug',
        'description',
        'price',
        'price_min',
        'price_max',
        'is_negotiable',
        'area_sqft',
        'area_sqm',
        'land_size',
        'bedrooms',
        'bathrooms',
        'toilets',
        'parking_spaces',
        'floors',
        'floor_number',
        'year_built',
        'youtube_url',
        'property_status',
        'status',
        'is_featured',
        'featured_until',
        'views_count',
        'published_at',
    ];

    // --------------- Attribute Casting ---------------
    protected function casts(): array
    {
        return [
            'price'          => 'decimal:2',
            'price_min'      => 'decimal:2',
            'price_max'      => 'decimal:2',
            'is_negotiable'  => 'boolean',
            'area_sqft'      => 'decimal:2',
            'area_sqm'       => 'decimal:2',
            'bedrooms'       => 'integer',
            'bathrooms'      => 'integer',
            'toilets'        => 'integer',
            'parking_spaces' => 'integer',
            'floors'         => 'integer',
            'floor_number'   => 'integer',
            'is_featured'    => 'boolean',
            'featured_until' => 'datetime',
            'views_count'    => 'integer',
            'published_at'   => 'datetime',
            'created_at'     => 'datetime',
            'updated_at'     => 'datetime',
        ];
    }

    // ============================================================
    // RELATIONSHIPS
    // ============================================================

    public function agent()
    {
        return $this->belongsTo(User::class, 'agent_id');
    }

    public function agentProfile()
    {
        return $this->belongsTo(AgentProfile::class, 'agent_id', 'user_id');
    }

    public function category()
    {
        return $this->belongsTo(PropertyCategory::class, 'category_id');
    }

    public function subcategory()
    {
        return $this->belongsTo(PropertySubcategory::class, 'subcategory_id');
    }

    public function label()
    {
        return $this->belongsTo(PropertyLabel::class, 'label_id');
    }

    public function images()
    {
        return $this->hasMany(PropertyImage::class, 'property_id')
            ->orderByDesc('is_cover')
            ->orderBy('display_order')
            ->orderBy('id');
    }

    public function attributes()
    {
        return $this->hasMany(PropertyAttribute::class, 'property_id')->orderBy('display_order');
    }

    public function location()
    {
        return $this->hasOne(PropertyLocation::class, 'property_id');
    }

    public function features()
    {
        return $this->belongsToMany(
            PropertyFeature::class,
            'su_property_feature_map',
            'property_id',
            'feature_id'
        );
    }

    public function inquiries()
    {
        return $this->hasMany(PropertyInquiry::class, 'property_id');
    }

    // ============================================================
    // SCOPES
    // ============================================================

    // --------------- Scope: listings visible to the public ---------------
    public function scopeActive($query)
    {
        return $query->where('status', 'active');
    }

    public function scopeForSale($query)
    {
        return $query->where('listing_type', 'sale');
    }

    public function scopeForRent($query)
    {
        return $query->where('listing_type', 'rent');
    }

    public function scopeFeatured($query)
    {
        return $query->where('is_featured', true);
    }

    public function scopeInTown($query, int $townId)
    {
        return $query->whereHas('location', fn ($q) => $q->where('town_id', $townId));
    }

    public function scopeInCounty($query, int $countyId)
    {
        return $query->whereHas('location', fn ($q) => $q->where('county_id', $countyId));
    }

    // ============================================================
    // HELPERS
    // ============================================================

    // --------------- Cover image, falling back to the first image ---------------
    public function coverImage(): ?PropertyImage
    {
        return $this->images->firstWhere('is_cover', true) ?? $this->images->first();
    }

    public function coverImageUrl(): string
    {
        return $this->coverImage()?->url ?? asset('images/property-placeholder.svg');
    }

    // --------------- Whether the listing is for sale or for rent, as a label ---------------
    public function getListingTypeLabelAttribute(): string
    {
        return $this->listing_type === 'rent' ? 'For Rent' : 'For Sale';
    }

    // --------------- Availability label shown on the badge ---------------
    public function getStatusLabelAttribute(): string
    {
        return match ($this->property_status) {
            'occupied' => 'Occupied',
            'sold'     => $this->listing_type === 'rent' ? 'Let' : 'Sold',
            default    => 'Available',
        };
    }

    // --------------- Formatted asking price, for example "KES 7,000,000" ---------------
    public function formattedPrice(): string
    {
        if ($this->price === null && $this->price_min === null) {
            return 'Price on application';
        }

        $symbol = \App\Models\Core\Setting::get('currency_symbol', 'KES');

        if ($this->price !== null) {
            $amount = number_format((float) $this->price, 0);
            $suffix = $this->listing_type === 'rent' ? ' / month' : '';

            return $symbol . ' ' . $amount . $suffix;
        }

        $min = number_format((float) $this->price_min, 0);
        $max = $this->price_max !== null ? number_format((float) $this->price_max, 0) : null;

        return $max ? "{$symbol} {$min} - {$symbol} {$max}" : "{$symbol} {$min}+";
    }

    // --------------- Normalize any YouTube URL format (watch, youtu.be, shorts, embed) into an embeddable URL ---------------
    public function youtubeEmbedUrl(): ?string
    {
        if (!$this->youtube_url) {
            return null;
        }

        $url = trim($this->youtube_url);
        $videoId = null;

        if (preg_match('/(?:watch\?v=|youtu\.be\/|shorts\/|embed\/)([A-Za-z0-9_-]{11})/', $url, $matches)) {
            $videoId = $matches[1];
        }

        if (!$videoId) {
            return null;
        }

        return 'https://www.youtube.com/embed/' . $videoId;
    }

    // --------------- Room and size summary line for cards ---------------
    public function quickFactsLine(): string
    {
        $parts = [];

        if ($this->bedrooms) {
            $parts[] = $this->bedrooms . ' Bed' . ($this->bedrooms > 1 ? 's' : '');
        }
        if ($this->bathrooms) {
            $parts[] = $this->bathrooms . ' Bath' . ($this->bathrooms > 1 ? 's' : '');
        }
        if ($this->land_size) {
            $parts[] = $this->land_size;
        } elseif ($this->area_sqft) {
            $parts[] = number_format((float) $this->area_sqft) . ' sq ft';
        }

        return implode(' - ', $parts);
    }

    // --------------- Plain text excerpt for meta descriptions and cards ---------------
    public function excerpt(int $length = 155): string
    {
        $text = trim(strip_tags((string) $this->description));

        return strlen($text) > $length ? rtrim(substr($text, 0, $length)) . '...' : $text;
    }
}
