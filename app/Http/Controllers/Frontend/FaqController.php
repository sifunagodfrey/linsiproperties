<?php

/* -------------------
   Frontend FAQ controller. Renders the public frequently asked
   questions page, sourced from the same su_faqs table managed in
   the admin panel.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\Faq;
use Illuminate\View\View;

class FaqController extends Controller
{
    public function index(): View
    {
        $faqs = Faq::activeOrdered()->get();

        return view('frontend.faq.index', compact('faqs'));
    }
}
