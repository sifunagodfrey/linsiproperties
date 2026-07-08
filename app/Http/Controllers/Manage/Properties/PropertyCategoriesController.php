<?php

/* -------------------
   Admin property category controller. Manages the top-level listing
   categories shown in the navigation and on the homepage.
------------------- */

namespace App\Http\Controllers\Manage\Properties;

use App\Http\Controllers\Controller;
use App\Models\Core\PropertyCategory;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\View\View;

class PropertyCategoriesController extends Controller
{
    public function index(): View
    {
        $categories = PropertyCategory::withCount('properties')
            ->orderBy('display_order')
            ->orderBy('name')
            ->paginate(30);

        return view('manage.properties.categories.index', compact('categories'));
    }

    public function store(Request $request): RedirectResponse
    {
        $data = $this->validated($request);
        $data['slug'] = $this->uniqueSlug($data['name']);

        PropertyCategory::create($data + ['created_at' => now()]);

        return back()->with('success', 'Category added.');
    }

    public function update(Request $request, int $id): RedirectResponse
    {
        $category = PropertyCategory::findOrFail($id);
        $data = $this->validated($request);

        if ($data['name'] !== $category->name) {
            $data['slug'] = $this->uniqueSlug($data['name'], $category->id);
        }

        $category->update($data);

        return back()->with('success', 'Category updated.');
    }

    public function destroy(int $id): RedirectResponse
    {
        $category = PropertyCategory::withCount('properties')->findOrFail($id);

        if ($category->properties_count > 0) {
            return back()->with('error', 'Cannot delete a category that still has listings. Move or delete those listings first.');
        }

        $category->delete();

        return back()->with('success', 'Category deleted.');
    }

    private function validated(Request $request): array
    {
        return $request->validate([
            'name'          => 'required|string|max:100',
            'description'   => 'nullable|string',
            'icon'          => 'nullable|string|max:100',
            'display_order' => 'nullable|integer|min:0',
            'is_active'     => 'nullable|boolean',
        ]) + ['is_active' => $request->boolean('is_active'), 'display_order' => (int) $request->input('display_order', 0)];
    }

    private function uniqueSlug(string $name, ?int $ignoreId = null): string
    {
        $base = Str::slug($name);
        $slug = $base;
        $i = 2;
        while (PropertyCategory::where('slug', $slug)->when($ignoreId, fn ($q) => $q->where('id', '!=', $ignoreId))->exists()) {
            $slug = $base . '-' . $i++;
        }
        return $slug;
    }
}
