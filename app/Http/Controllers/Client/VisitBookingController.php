<?php

/* -------------------
   Client visit booking controller. Lets a logged in visitor see
   every property viewing they have requested and its current status.
------------------- */

namespace App\Http\Controllers\Client;

use App\Http\Controllers\Controller;
use App\Models\Core\VisitBooking;
use Illuminate\Support\Facades\Auth;
use Illuminate\View\View;

class VisitBookingController extends Controller
{
    public function index(): View
    {
        $bookings = VisitBooking::forUser(Auth::id())
            ->with('property')
            ->latest('visit_date')
            ->paginate(10);

        return view('client.visit-bookings.index', compact('bookings'));
    }
}
