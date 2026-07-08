<?php

/* -------------------
   Frontend agent controller. Renders the public agent directory and
   each agent's profile page with their active listings.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\AgentProfile;
use Illuminate\View\View;

class AgentController extends Controller
{
    public function index(): View
    {
        return view('frontend.agents.index');
    }

    public function show(string $slug): View
    {
        $agent = AgentProfile::active()->where('slug', $slug)->firstOrFail();

        $properties = $agent->properties()
            ->active()
            ->with(['images', 'category', 'location.town', 'location.county'])
            ->latest('published_at')
            ->paginate(9);

        return view('frontend.agents.show', compact('agent', 'properties'));
    }
}
