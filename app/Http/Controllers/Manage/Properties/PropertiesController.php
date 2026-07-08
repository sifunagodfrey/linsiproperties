<?php

/* -------------------
   Admin property listing controller. Full create, edit, publish and
   delete workflow for listings, including image uploads, the single
   location row, amenity features and free form specification
   attributes. Slugs are generated from the title and kept unique.
------------------- */

namespace App\Http\Controllers\Manage\Properties;

use App\Http\Controllers\Controller;
use App\Models\Core\AgentProfile;
use App\Models\Core\County;
use App\Models\Core\Property;
use App\Models\Core\PropertyCategory;
use App\Models\Core\PropertyFeature;
use App\Models\Core\PropertyImage;
use App\Models\Core\PropertyLabel;
use App\Models\Core\PropertySubcategory;
use App\Models\Core\Town;
use App\Models\User;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Str;
use Illuminate\View\View;

class PropertiesController extends Controller
{
    // ---------------
    // Listing index with filters
    // ---------------
    public function index(Request $request): View
    {
        $query = Property::with(['category', 'location.town', 'agent'])
            ->withCount('images');

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        if ($request->filled('type')) {
            $query->where('listing_type', $request->type);
        }

        if ($request->filled('q')) {
            $query->where('title', 'like', '%' . $request->q . '%');
        }

        $properties = $query->latest('created_at')->paginate(20)->withQueryString();

        return view('manage.properties.listings.index', compact('properties'));
    }

    // ---------------
    // Create form
    // ---------------
    public function create(): View
    {
        return view('manage.properties.listings.create', $this->formData());
    }

    // ---------------
    // Store a new listing
    // ---------------
    public function store(Request $request): RedirectResponse
    {
        $data = $this->validateListing($request);

        $property = DB::transaction(function () use ($request, $data) {
            $property = Property::create($this->listingAttributes($data, $request));

            $this->syncLocation($property, $data);
            $this->syncFeatures($property, $request);
            $this->handleImageUploads($property, $request);

            return $property;
        });

        return redirect()->route('manage.properties.listings.edit', $property->id)
            ->with('success', 'Property created. You can now add more photos or publish it.');
    }

    // ---------------
    // Edit form
    // ---------------
    public function edit(int $id): View
    {
        $property = Property::with(['images', 'features', 'location', 'attributes'])->findOrFail($id);

        return view('manage.properties.listings.edit', array_merge($this->formData(), compact('property')));
    }

    // ---------------
    // Update an existing listing
    // ---------------
    public function update(Request $request, int $id): RedirectResponse
    {
        $property = Property::findOrFail($id);
        $data     = $this->validateListing($request, $property->id);

        DB::transaction(function () use ($property, $request, $data) {
            $property->update($this->listingAttributes($data, $request, $property));
            $this->syncLocation($property, $data);
            $this->syncFeatures($property, $request);
            $this->handleImageUploads($property, $request);
        });

        return redirect()->route('manage.properties.listings.edit', $property->id)
            ->with('success', 'Property updated.');
    }

    // ---------------
    // Toggle published / draft
    // ---------------
    public function togglePublish(int $id): RedirectResponse
    {
        $property = Property::findOrFail($id);

        if ($property->status === 'active') {
            $property->update(['status' => 'draft']);
            $message = 'Property unpublished and moved to drafts.';
        } else {
            $property->update([
                'status'       => 'active',
                'published_at' => $property->published_at ?? now(),
            ]);
            $message = 'Property published and now live on the website.';
        }

        return back()->with('success', $message);
    }

    // ---------------
    // Delete a listing
    // ---------------
    public function destroy(int $id): RedirectResponse
    {
        $property = Property::with('images')->findOrFail($id);

        foreach ($property->images as $image) {
            $this->deleteImageFiles($image);
        }

        $property->delete();

        return redirect()->route('manage.properties.listings.index')
            ->with('success', 'Property deleted.');
    }

    // ---------------
    // Delete a single image (AJAX or form post from the edit page)
    // ---------------
    public function deleteImage(int $id, int $imageId): RedirectResponse
    {
        $image = PropertyImage::where('property_id', $id)->findOrFail($imageId);
        $this->deleteImageFiles($image);
        $image->delete();

        return back()->with('success', 'Image removed.');
    }

    // ---------------
    // Mark one image as the cover photo
    // ---------------
    public function setCover(int $id, int $imageId): RedirectResponse
    {
        PropertyImage::where('property_id', $id)->update(['is_cover' => 0]);
        PropertyImage::where('property_id', $id)->where('id', $imageId)->update(['is_cover' => 1]);

        return back()->with('success', 'Cover photo updated.');
    }

    // ============================================================
    // INTERNAL HELPERS
    // ============================================================

    // ---------------
    // Reference data shared by the create and edit forms
    // ---------------
    private function formData(): array
    {
        return [
            'categories'    => PropertyCategory::orderBy('display_order')->orderBy('name')->get(),
            'subcategories' => PropertySubcategory::orderBy('name')->get(),
            'labels'        => PropertyLabel::orderBy('name')->get(),
            'features'      => PropertyFeature::orderBy('display_order')->orderBy('name')->get(),
            'counties'      => County::orderBy('name')->get(),
            'towns'         => Town::orderBy('name')->get(),
            'agents'        => User::whereHas('roles', fn ($q) => $q->whereIn('slug', ['agent', 'admin', 'super_admin']))
                ->orderBy('first_name')
                ->get(),
        ];
    }

    // ---------------
    // Validation rules for create and update
    // ---------------
    private function validateListing(Request $request, ?int $ignoreId = null): array
    {
        return $request->validate([
            'agent_id'        => 'required|exists:su_users,id',
            'category_id'     => 'required|exists:su_property_categories,id',
            'subcategory_id'  => 'nullable|exists:su_property_subcategories,id',
            'label_id'        => 'nullable|exists:su_property_labels,id',
            'listing_type'    => 'required|in:sale,rent',
            'title'           => 'required|string|max:200',
            'description'     => 'nullable|string',
            'price'           => 'nullable|numeric|min:0',
            'price_min'       => 'nullable|numeric|min:0',
            'price_max'       => 'nullable|numeric|min:0',
            'is_negotiable'   => 'nullable|boolean',
            'land_size'       => 'nullable|string|max:50',
            'area_sqft'       => 'nullable|numeric|min:0',
            'bedrooms'        => 'nullable|integer|min:0|max:255',
            'bathrooms'       => 'nullable|integer|min:0|max:255',
            'toilets'         => 'nullable|integer|min:0|max:255',
            'parking_spaces'  => 'nullable|integer|min:0|max:255',
            'floors'          => 'nullable|integer|min:0|max:255',
            'floor_number'    => 'nullable|integer|min:0|max:255',
            'year_built'      => 'nullable|integer|min:1900|max:' . (date('Y') + 2),
            'youtube_url'     => 'nullable|url|max:500',
            'property_status' => 'required|in:open,occupied,sold',
            'status'          => 'required|in:active,draft,archived,pending_review',
            'is_featured'     => 'nullable|boolean',
            // Location
            'county_id'       => 'required|exists:su_counties,id',
            'town_id'         => 'nullable|exists:su_towns,id',
            'address_line'    => 'nullable|string|max:300',
            'latitude'        => 'nullable|numeric',
            'longitude'       => 'nullable|numeric',
            'hide_exact_location' => 'nullable|boolean',
            // Relations
            'features'        => 'nullable|array',
            'features.*'      => 'integer|exists:su_property_features,id',
            'images'          => 'nullable|array',
            'images.*'        => 'image|mimes:jpg,jpeg,png,webp|max:6144',
            // Attributes
            'attr_keys'       => 'nullable|array',
            'attr_keys.*'     => 'nullable|string|max:100',
            'attr_values'     => 'nullable|array',
            'attr_values.*'   => 'nullable|string|max:300',
        ]);
    }

    // ---------------
    // Map validated input to property column values, generating a
    // unique slug from the title.
    // ---------------
    private function listingAttributes(array $data, Request $request, ?Property $property = null): array
    {
        $slug = $property?->slug;

        if (! $slug || ($property && $property->title !== $data['title'])) {
            $slug = $this->uniqueSlug($data['title'], $property?->id);
        }

        return [
            'agent_id'        => $data['agent_id'],
            'category_id'     => $data['category_id'],
            'subcategory_id'  => $data['subcategory_id'] ?? null,
            'label_id'        => $data['label_id'] ?? null,
            'listing_type'    => $data['listing_type'],
            'title'           => $data['title'],
            'slug'            => $slug,
            'description'     => $data['description'] ?? null,
            'price'           => $data['price'] ?? null,
            'price_min'       => $data['price_min'] ?? null,
            'price_max'       => $data['price_max'] ?? null,
            'is_negotiable'   => $request->boolean('is_negotiable'),
            'land_size'       => $data['land_size'] ?? null,
            'area_sqft'       => $data['area_sqft'] ?? null,
            'bedrooms'        => $data['bedrooms'] ?? null,
            'bathrooms'       => $data['bathrooms'] ?? null,
            'toilets'         => $data['toilets'] ?? null,
            'parking_spaces'  => $data['parking_spaces'] ?? null,
            'floors'          => $data['floors'] ?? null,
            'floor_number'    => $data['floor_number'] ?? null,
            'year_built'      => $data['year_built'] ?? null,
            'youtube_url'     => $data['youtube_url'] ?? null,
            'property_status' => $data['property_status'],
            'status'          => $data['status'],
            'is_featured'     => $request->boolean('is_featured'),
            'published_at'    => $data['status'] === 'active'
                ? ($property?->published_at ?? now())
                : $property?->published_at,
        ];
    }

    // ---------------
    // Build a unique slug, suffixing -2, -3 etc on collision
    // ---------------
    private function uniqueSlug(string $title, ?int $ignoreId = null): string
    {
        $base = Str::slug($title);
        $slug = $base;
        $i    = 2;

        while (Property::where('slug', $slug)->when($ignoreId, fn ($q) => $q->where('id', '!=', $ignoreId))->exists()) {
            $slug = $base . '-' . $i;
            $i++;
        }

        return $slug;
    }

    // ---------------
    // Create or update the single location row and the attribute rows
    // ---------------
    private function syncLocation(Property $property, array $data): void
    {
        $property->location()->updateOrCreate(
            ['property_id' => $property->id],
            [
                'county_id'           => $data['county_id'],
                'town_id'             => $data['town_id'] ?? null,
                'address_line'        => $data['address_line'] ?? null,
                'latitude'            => $data['latitude'] ?? null,
                'longitude'           => $data['longitude'] ?? null,
                'hide_exact_location' => isset($data['hide_exact_location']) ? (bool) $data['hide_exact_location'] : false,
            ]
        );

        // ---------------
        // Replace attribute rows wholesale: simpler and avoids orphans.
        // ---------------
        $property->attributes()->delete();

        $keys   = $data['attr_keys'] ?? [];
        $values = $data['attr_values'] ?? [];
        $order  = 1;

        foreach ($keys as $i => $key) {
            $key   = trim((string) $key);
            $value = trim((string) ($values[$i] ?? ''));

            if ($key !== '' && $value !== '') {
                $property->attributes()->create([
                    'attribute_key'   => Str::slug($key, '_'),
                    'attribute_value' => $value,
                    'display_order'   => $order++,
                ]);
            }
        }
    }

    // ---------------
    // Sync the many-to-many feature map
    // ---------------
    private function syncFeatures(Property $property, Request $request): void
    {
        $property->features()->sync($request->input('features', []));
    }

    // ---------------
    // Move uploaded images into public/uploads/properties and record them
    // ---------------
    private function handleImageUploads(Property $property, Request $request): void
    {
        if (! $request->hasFile('images')) {
            return;
        }

        $destination = public_path('uploads/properties');
        if (! is_dir($destination)) {
            mkdir($destination, 0755, true);
        }

        $hasCover = $property->images()->where('is_cover', 1)->exists();
        $order    = (int) $property->images()->max('display_order');

        foreach ($request->file('images') as $file) {
            $filename = time() . '_' . Str::random(8) . '.' . $file->getClientOriginalExtension();
            $file->move($destination, $filename);

            $property->images()->create([
                'filename'          => $filename,
                'original_filename' => $file->getClientOriginalName(),
                'file_path'         => 'uploads/properties/' . $filename,
                'mime_type'         => $file->getClientMimeType(),
                'is_cover'          => $hasCover ? 0 : 1,
                'display_order'     => ++$order,
                'alt_text'          => $property->title,
            ]);

            $hasCover = true;
        }
    }

    // ---------------
    // Remove the physical files for an image record
    // ---------------
    private function deleteImageFiles(PropertyImage $image): void
    {
        foreach ([$image->file_path, $image->watermarked_path] as $path) {
            if ($path && file_exists(public_path($path))) {
                @unlink(public_path($path));
            }
        }
    }
}
