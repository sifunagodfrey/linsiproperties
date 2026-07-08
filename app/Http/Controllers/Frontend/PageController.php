<?php

/* -------------------
   Frontend static page controller. Renders editable pages stored in
   su_pages, such as Terms and Conditions, Privacy Policy and Cookie
   Policy, looked up by slug.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\Page;
use Illuminate\View\View;

class PageController extends Controller
{
    public function show(string $slug): View
    {
        $page = Page::active()->where('slug', $slug)->firstOrFail();

        return view('frontend.pages.show', compact('page'));
    }
}
