<?php

/* -------------------
   Frontend blog controller. Lists published blog posts with search
   and category filtering, and renders a single post with related
   articles from the same category.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Frontend\Blog;
use App\Models\Manage\Blogs\BlogCategory;
use Illuminate\Http\Request;
use Illuminate\View\View;

class BlogController extends Controller
{
    public function index(Request $request): View
    {
        $categories = BlogCategory::orderBy('name')->get();

        $query = Blog::published()->with(['author', 'category']);

        if ($request->filled('category')) {
            $category = $categories->firstWhere('slug', $request->get('category'));
            $query->where('category_id', $category?->id ?? 0);
        }

        if ($request->filled('search')) {
            $search = $request->get('search');
            $query->where(function ($q) use ($search) {
                $q->where('title', 'like', "%{$search}%")
                    ->orWhere('excerpt', 'like', "%{$search}%");
            });
        }

        $posts = $query->latest('published_at')->paginate(9)->withQueryString();

        $featured = Blog::published()->with(['author', 'category'])
            ->whereNotNull('thumbnail')
            ->latest('published_at')
            ->first();

        return view('frontend.blog.index', compact('categories', 'posts', 'featured'));
    }

    public function show(string $slug): View
    {
        $post = Blog::published()->with(['author', 'category', 'tags'])
            ->where('slug', $slug)
            ->firstOrFail();

        $post->increment('views');

        $related = Blog::published()
            ->where('id', '!=', $post->id)
            ->where('category_id', $post->category_id)
            ->latest('published_at')
            ->limit(3)
            ->get();

        return view('frontend.blog.show', compact('post', 'related'));
    }
}
