<?php

/* -------------------
   Frontend mortgage controller. Renders the mortgage calculator page
   with the saved presets and default rate, term and down payment
   from site settings. The calculation itself runs in the browser.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\MortgagePreset;
use App\Models\Core\Setting;
use Illuminate\View\View;

class MortgageController extends Controller
{
    public function index(): View
    {
        $presets = MortgagePreset::active()->orderByDesc('is_default')->get();

        $defaults = [
            'rate'        => (float) Setting::get('mortgage_default_rate', '13'),
            'term'        => (int) Setting::get('mortgage_default_term', '20'),
            'downPayment' => (float) Setting::get('mortgage_default_down_payment', '20'),
        ];

        return view('frontend.mortgage-calculator.index', compact('presets', 'defaults'));
    }
}
