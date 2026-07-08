<?php

/* -------------------
   Admin property label controller. Manages the coloured badges such
   as Featured, Hot Offer and New Listing shown on listing cards.
------------------- */

namespace App\Http\Controllers\Manage\Properties;

use App\Http\Controllers\Controller;
use App\Models\Core\PropertyLabel;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PropertyLabelsController extends Controller
{
    public function index(): View
    {
        $labels = PropertyLabel::orderBy('name')->paginate(30);

        return view('manage.properties.labels.index', compact('labels'));
    }

    public function store(Request $request): RedirectResponse
    {
        PropertyLabel::create($this->validated($request) + ['created_at' => now()]);

        return back()->with('success', 'Label added.');
    }

    public function update(Request $request, int $id): RedirectResponse
    {
        PropertyLabel::findOrFail($id)->update($this->validated($request));

        return back()->with('success', 'Label updated.');
    }

    public function destroy(int $id): RedirectResponse
    {
        PropertyLabel::findOrFail($id)->delete();

        return back()->with('success', 'Label deleted.');
    }

    private function validated(Request $request): array
    {
        return $request->validate([
            'name'           => 'required|string|max:60',
            'color_hex'      => 'required|string|max:7',
            'text_color_hex' => 'required|string|max:7',
            'is_active'      => 'nullable|boolean',
        ]) + ['is_active' => $request->boolean('is_active')];
    }
}
