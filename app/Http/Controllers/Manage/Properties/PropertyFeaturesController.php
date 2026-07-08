<?php

/* -------------------
   Admin property feature controller. Manages the amenity list, for
   example Swimming Pool, Borehole or Gated Community, that listings
   can be tagged with.
------------------- */

namespace App\Http\Controllers\Manage\Properties;

use App\Http\Controllers\Controller;
use App\Models\Core\PropertyFeature;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PropertyFeaturesController extends Controller
{
    public function index(): View
    {
        $features = PropertyFeature::withCount('properties')
            ->orderBy('display_order')
            ->orderBy('name')
            ->paginate(40);

        return view('manage.properties.features.index', compact('features'));
    }

    public function store(Request $request): RedirectResponse
    {
        PropertyFeature::create($this->validated($request));

        return back()->with('success', 'Feature added.');
    }

    public function update(Request $request, int $id): RedirectResponse
    {
        PropertyFeature::findOrFail($id)->update($this->validated($request));

        return back()->with('success', 'Feature updated.');
    }

    public function destroy(int $id): RedirectResponse
    {
        PropertyFeature::findOrFail($id)->delete();

        return back()->with('success', 'Feature deleted.');
    }

    private function validated(Request $request): array
    {
        return $request->validate([
            'name'          => 'required|string|max:100',
            'icon'          => 'nullable|string|max:100',
            'display_order' => 'nullable|integer|min:0',
            'is_active'     => 'nullable|boolean',
        ]) + ['is_active' => $request->boolean('is_active'), 'display_order' => (int) $request->input('display_order', 0)];
    }
}
