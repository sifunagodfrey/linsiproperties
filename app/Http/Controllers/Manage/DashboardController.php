<?php

/* -------------------
   Admin dashboard controller. Summarises the platform at a glance:
   listing counts by status and type, recent inquiries and visit
   bookings, top viewed properties and the agent roster.
------------------- */

namespace App\Http\Controllers\Manage;

use App\Http\Controllers\Controller;
use App\Models\Core\AgentProfile;
use App\Models\Core\Property;
use App\Models\Core\PropertyInquiry;
use App\Models\Core\VisitBooking;
use Illuminate\View\View;

class DashboardController extends Controller
{
    public function index(): View
    {
        $totalProperties  = Property::count();
        $activeProperties = Property::where('status', 'active')->count();
        $forSale          = Property::active()->forSale()->count();
        $forRent          = Property::active()->forRent()->count();

        $newInquiries   = PropertyInquiry::where('status', 'new')->count();
        $pendingVisits  = VisitBooking::where('status', 'pending')->count();
        $totalAgents    = AgentProfile::where('is_active', true)->count();

        $recentInquiries = PropertyInquiry::with('property')
            ->latest('created_at')
            ->limit(6)
            ->get();

        $upcomingVisits = VisitBooking::with('property')
            ->where('visit_date', '>=', now()->toDateString())
            ->whereIn('status', ['pending', 'confirmed'])
            ->orderBy('visit_date')
            ->limit(6)
            ->get();

        $topViewed = Property::active()
            ->orderByDesc('views_count')
            ->limit(5)
            ->get(['id', 'title', 'slug', 'views_count']);

        return view('manage.dashboard.index', compact(
            'totalProperties',
            'activeProperties',
            'forSale',
            'forRent',
            'newInquiries',
            'pendingVisits',
            'totalAgents',
            'recentInquiries',
            'upcomingVisits',
            'topViewed'
        ));
    }
}
