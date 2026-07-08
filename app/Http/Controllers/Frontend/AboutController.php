<?php

/* -------------------
   Frontend about controller. Renders the About Us page, with a few
   live numbers pulled from the database to back up the page's claims.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\AgentProfile;
use App\Models\Core\Property;
use App\Models\Core\Town;
use Illuminate\View\View;

class AboutController extends Controller
{
    public function index(): View
    {
        $activeListings = Property::active()->count();
        $agentCount     = AgentProfile::active()->count();
        $townCount      = Town::whereIn('id', function ($q) {
            $q->select('town_id')->from('su_property_locations')->whereNotNull('town_id');
        })->count();

        return view('frontend.about.index', compact('activeListings', 'agentCount', 'townCount'));
    }
}
