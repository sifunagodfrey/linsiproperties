<?php

/* -------------------
   Frontend search controller. Powers the full search results page
   and the small predictive dropdown in the header search bar.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\Property;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\View\View;

class SearchController extends Controller
{
    public function index(Request $request): View
    {
        $term = trim((string) $request->get('q', ''));

        $properties = Property::active()
            ->with(['images', 'category', 'label', 'location.town', 'location.county'])
            ->when($term, function ($q) use ($term) {
                $q->where(function ($qq) use ($term) {
                    $qq->where('title', 'like', "%{$term}%")
                        ->orWhere('description', 'like', "%{$term}%");
                })->orWhereHas('location.town', fn ($lq) => $lq->where('name', 'like', "%{$term}%"));
            })
            ->latest('published_at')
            ->paginate(12)
            ->withQueryString();

        return view('frontend.search.index', compact('properties', 'term'));
    }

    public function suggestions(Request $request): JsonResponse
    {
        $term = trim((string) $request->get('q', ''));

        if (mb_strlen($term) < 2) {
            return response()->json([]);
        }

        $results = Property::active()
            ->with('images')
            ->where('title', 'like', "%{$term}%")
            ->orderByDesc('is_featured')
            ->limit(6)
            ->get()
            ->map(fn ($property) => [
                'id'            => $property->id,
                'slug'          => $property->slug,
                'name'          => $property->title,
                'thumb'         => $property->coverImageUrl(),
                'category'      => $property->category?->name,
                'price_display' => $property->formattedPrice(),
            ]);

        return response()->json($results);
    }
}
