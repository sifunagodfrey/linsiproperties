<?php

/* -------------------
   Client dashboard controller. Shows a logged in visitor a short
   overview of their own inquiries and visit bookings.
------------------- */

namespace App\Http\Controllers\Client;

use App\Http\Controllers\Controller;
use App\Models\Core\PropertyInquiry;
use App\Models\Core\VisitBooking;
use Illuminate\Support\Facades\Auth;
use Illuminate\View\View;

class DashboardController extends Controller
{
    public function index(): View
    {
        $userId = Auth::id();

        $recentInquiries = PropertyInquiry::forUser($userId)
            ->with('property')
            ->latest('created_at')
            ->limit(5)
            ->get();

        $recentBookings = VisitBooking::forUser($userId)
            ->with('property')
            ->latest('created_at')
            ->limit(5)
            ->get();

        $inquiryCount = PropertyInquiry::forUser($userId)->count();
        $bookingCount = VisitBooking::forUser($userId)->count();

        return view('client.dashboard.index', compact(
            'recentInquiries',
            'recentBookings',
            'inquiryCount',
            'bookingCount'
        ));
    }
}
