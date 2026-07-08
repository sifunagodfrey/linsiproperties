<?php

/* -------------------
   Frontend home controller. Builds every homepage section: hero
   search, featured listings, browse by category, browse by location
   with Ongata Rongai and its environs first, recently listed
   properties and a short blog teaser.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\Property;
use App\Models\Core\PropertyCategory;
use App\Models\Core\Town;
use App\Models\Frontend\Blog;
use Illuminate\View\View;

class HomeController extends Controller
{
    // ---------------
    // Town slugs prioritised on the homepage and across the site,
    // since Ongata Rongai and its environs are the primary market.
    // ---------------
    private const PRIORITY_TOWN_SLUGS = ['ongata-rongai', 'ngong', 'kiserian', 'langata', 'kitengela'];

    public function index(): View
    {
        $categories = PropertyCategory::activeOrdered()
            ->withCount(['properties' => fn ($q) => $q->where('status', 'active')])
            ->get()
            ->filter(fn ($category) => $category->properties_count > 0)
            ->values();

        $priorityTowns = Town::whereIn('slug', self::PRIORITY_TOWN_SLUGS)
            ->orderByRaw('FIELD(slug, "' . implode('","', self::PRIORITY_TOWN_SLUGS) . '")')
            ->get()
            ->filter(fn ($town) => $town->active_property_count > 0)
            ->values();

        $featured = Property::active()
            ->with(['images', 'category', 'label', 'location.town', 'location.county'])
            ->where('is_featured', true)
            ->latest('published_at')
            ->limit(8)
            ->get();

        if ($featured->count() < 4) {
            $more = Property::active()
                ->with(['images', 'category', 'label', 'location.town', 'location.county'])
                ->whereNotIn('id', $featured->pluck('id'))
                ->latest('published_at')
                ->limit(8 - $featured->count())
                ->get();

            $featured = $featured->concat($more);
        }

        $forSale = Property::active()
            ->forSale()
            ->with(['images', 'category', 'label', 'location.town', 'location.county'])
            ->inRandomOrder()
            ->limit(8)
            ->get();

        $recent = Property::active()
            ->with(['images', 'category', 'label', 'location.town', 'location.county'])
            ->latest('published_at')
            ->limit(8)
            ->get();

        $forSaleCount = Property::active()->forSale()->count();
        $forRentCount = Property::active()->forRent()->count();

        $latestPosts = Blog::published()
            ->with('category')
            ->latest('published_at')
            ->limit(3)
            ->get();

        return view('frontend.home.index', compact(
            'categories',
            'priorityTowns',
            'featured',
            'forSale',
            'recent',
            'forSaleCount',
            'forRentCount',
            'latestPosts'
        ));
    }
}