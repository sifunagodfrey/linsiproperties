<?php

/* -------------------
   Frontend location controller. Renders the locations index and a
   dedicated landing page per town. Ongata Rongai and its environs
   (Ngong, Kiserian, Langata, Kitengela) are the primary market for
   this site, so each page leads with a direct answer block aimed at
   answer engines before listing the available properties.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\Property;
use App\Models\Core\Town;
use Illuminate\View\View;

class LocationController extends Controller
{
    // ---------------
    // Town slugs prioritised at the top of the index page
    // ---------------
    private const PRIORITY_TOWN_SLUGS = ['ongata-rongai', 'ngong', 'kiserian', 'langata', 'kitengela'];

    public function index(): View
    {
        $towns = Town::with('county')
            ->whereIn('id', function ($q) {
                $q->select('town_id')->from('su_property_locations')->whereNotNull('town_id');
            })
            ->get()
            ->sortBy(function ($town) {
                $priority = array_search($town->slug, self::PRIORITY_TOWN_SLUGS, true);

                return $priority === false ? 99 + $town->id : $priority;
            })
            ->values();

        return view('frontend.locations.index', compact('towns'));
    }

    // ---------------
    // Single town landing page, for example
    // "Property for Sale and Rent in Ongata Rongai"
    // ---------------
    public function show(string $slug): View
    {
        $town = Town::with('county')->where('slug', $slug)->firstOrFail();

        $properties = Property::active()
            ->with(['images', 'category', 'label'])
            ->whereHas('location', fn ($q) => $q->where('town_id', $town->id))
            ->latest('published_at')
            ->paginate(12);

        $forSaleCount = Property::active()->forSale()
            ->whereHas('location', fn ($q) => $q->where('town_id', $town->id))
            ->count();

        $forRentCount = Property::active()->forRent()
            ->whereHas('location', fn ($q) => $q->where('town_id', $town->id))
            ->count();

        $nearbyTowns = Town::where('county_id', $town->county_id)
            ->where('id', '!=', $town->id)
            ->orderBy('name')
            ->limit(6)
            ->get();

        return view('frontend.locations.show', compact('town', 'properties', 'forSaleCount', 'forRentCount', 'nearbyTowns'));
    }
}
