<?php

/* -------------------
   Frontend property category controller. Renders the category index
   (Land, Apartment, House, Townhouse, Commercial, Warehouse, Project)
   and each category landing page, written to answer the question a
   visitor is most likely searching for directly on the page.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\Property;
use App\Models\Core\PropertyCategory;
use Illuminate\View\View;

class PropertyCategoryController extends Controller
{
    // ---------------
    // Category index page
    // ---------------
    public function index(): View
    {
        $categories = PropertyCategory::activeOrdered()
            ->withCount(['properties' => fn ($q) => $q->where('status', 'active')])
            ->get();

        return view('frontend.property-categories.index', compact('categories'));
    }

    // ---------------
    // Single category landing page, for example "Land for Sale and
    // Rent in Ongata Rongai and Environs"
    // ---------------
    public function show(string $slug): View
    {
        $category = PropertyCategory::activeOrdered()->where('slug', $slug)->firstOrFail();

        $subcategories = $category->subcategories()
            ->withCount(['properties' => fn ($q) => $q->where('status', 'active')])
            ->get();

        $properties = Property::active()
            ->with(['images', 'subcategory', 'label', 'location.town', 'location.county'])
            ->where('category_id', $category->id)
            ->latest('published_at')
            ->paginate(12);

        return view('frontend.property-categories.show', compact('category', 'subcategories', 'properties'));
    }
}
