<?php

/* -------------------
   Admin property subcategory controller. Manages the finer grained
   listing types that sit beneath each category.
------------------- */

namespace App\Http\Controllers\Manage\Properties;

use App\Http\Controllers\Controller;
use App\Models\Core\PropertyCategory;
use App\Models\Core\PropertySubcategory;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\View\View;

class PropertySubcategoriesController extends Controller
{
    public function index(): View
    {
        $subcategories = PropertySubcategory::with('category')
            ->withCount('properties')
            ->orderBy('category_id')
            ->orderBy('display_order')
            ->paginate(40);

        $categories = PropertyCategory::orderBy('name')->get();

        return view('manage.properties.subcategories.index', compact('subcategories', 'categories'));
    }

    public function store(Request $request): RedirectResponse
    {
        $data = $this->validated($request);
        $data['slug'] = $this->uniqueSlug($data['name']);

        PropertySubcategory::create($data);

        return back()->with('success', 'Subcategory added.');
    }

    public function update(Request $request, int $id): RedirectResponse
    {
        $sub = PropertySubcategory::findOrFail($id);
        $data = $this->validated($request);

        if ($data['name'] !== $sub->name) {
            $data['slug'] = $this->uniqueSlug($data['name'], $sub->id);
        }

        $sub->update($data);

        return back()->with('success', 'Subcategory updated.');
    }

    public function destroy(int $id): RedirectResponse
    {
        $sub = PropertySubcategory::withCount('properties')->findOrFail($id);

        if ($sub->properties_count > 0) {
            return back()->with('error', 'Cannot delete a subcategory that still has listings.');
        }

        $sub->delete();

        return back()->with('success', 'Subcategory deleted.');
    }

    private function validated(Request $request): array
    {
        return $request->validate([
            'category_id'   => 'required|exists:su_property_categories,id',
            'name'          => 'required|string|max:100',
            'display_order' => 'nullable|integer|min:0',
            'is_active'     => 'nullable|boolean',
        ]) + ['is_active' => $request->boolean('is_active'), 'display_order' => (int) $request->input('display_order', 0)];
    }

    private function uniqueSlug(string $name, ?int $ignoreId = null): string
    {
        $base = Str::slug($name);
        $slug = $base;
        $i = 2;
        while (PropertySubcategory::where('slug', $slug)->when($ignoreId, fn ($q) => $q->where('id', '!=', $ignoreId))->exists()) {
            $slug = $base . '-' . $i++;
        }
        return $slug;
    }
}
