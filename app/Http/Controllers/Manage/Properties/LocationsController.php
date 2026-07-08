<?php

/* -------------------
   Admin locations controller. Manages the geographic hierarchy of
   counties, towns and areas used to tag and filter listings.
------------------- */

namespace App\Http\Controllers\Manage\Properties;

use App\Http\Controllers\Controller;
use App\Models\Core\Area;
use App\Models\Core\County;
use App\Models\Core\Town;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\View\View;

class LocationsController extends Controller
{
    public function index(): View
    {
        $counties = County::orderBy('name')->get();
        $towns    = Town::with('county')->orderBy('name')->get();
        $areas    = Area::with('town')->orderBy('name')->get();

        return view('manage.properties.locations.index', compact('counties', 'towns', 'areas'));
    }

    // ---------------
    // Towns
    // ---------------
    public function storeTown(Request $request): RedirectResponse
    {
        $data = $request->validate([
            'county_id' => 'required|exists:su_counties,id',
            'name'      => 'required|string|max:100',
            'is_active' => 'nullable|boolean',
        ]);

        Town::create([
            'county_id' => $data['county_id'],
            'name'      => $data['name'],
            'slug'      => $this->uniqueSlug(Town::class, $data['name']),
            'is_active' => $request->boolean('is_active'),
        ]);

        return back()->with('success', 'Town added.');
    }

    public function updateTown(Request $request, int $id): RedirectResponse
    {
        $town = Town::findOrFail($id);

        $data = $request->validate([
            'county_id' => 'required|exists:su_counties,id',
            'name'      => 'required|string|max:100',
            'is_active' => 'nullable|boolean',
        ]);

        $town->update([
            'county_id' => $data['county_id'],
            'name'      => $data['name'],
            'slug'      => $data['name'] !== $town->name ? $this->uniqueSlug(Town::class, $data['name'], $town->id) : $town->slug,
            'is_active' => $request->boolean('is_active'),
        ]);

        return back()->with('success', 'Town updated.');
    }

    public function destroyTown(int $id): RedirectResponse
    {
        Town::findOrFail($id)->delete();

        return back()->with('success', 'Town deleted.');
    }

    // ---------------
    // Areas
    // ---------------
    public function storeArea(Request $request): RedirectResponse
    {
        $data = $request->validate([
            'town_id'   => 'required|exists:su_towns,id',
            'name'      => 'required|string|max:100',
            'is_active' => 'nullable|boolean',
        ]);

        Area::create([
            'town_id'   => $data['town_id'],
            'name'      => $data['name'],
            'slug'      => $this->uniqueSlug(Area::class, $data['name']),
            'is_active' => $request->boolean('is_active'),
        ]);

        return back()->with('success', 'Area added.');
    }

    public function destroyArea(int $id): RedirectResponse
    {
        Area::findOrFail($id)->delete();

        return back()->with('success', 'Area deleted.');
    }

    // ---------------
    // Slug helper that works for either Town or Area
    // ---------------
    private function uniqueSlug(string $model, string $name, ?int $ignoreId = null): string
    {
        $base = Str::slug($name);
        $slug = $base;
        $i = 2;
        while ($model::where('slug', $slug)->when($ignoreId, fn ($q) => $q->where('id', '!=', $ignoreId))->exists()) {
            $slug = $base . '-' . $i++;
        }
        return $slug;
    }
}
