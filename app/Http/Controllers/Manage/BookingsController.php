<?php

/* -------------------
   Admin visit booking controller. Lists scheduled property viewings
   and lets staff confirm, reject, complete or cancel them.
------------------- */

namespace App\Http\Controllers\Manage;

use App\Http\Controllers\Controller;
use App\Models\Core\VisitBooking;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class BookingsController extends Controller
{
    public function index(Request $request): View
    {
        $query = VisitBooking::with('property');

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        $bookings = $query->orderByDesc('visit_date')->paginate(20)->withQueryString();

        return view('manage.bookings.index', compact('bookings'));
    }

    public function confirm(int $id): RedirectResponse
    {
        VisitBooking::findOrFail($id)->update([
            'status'       => 'confirmed',
            'confirmed_at' => now(),
        ]);

        return back()->with('success', 'Visit confirmed.');
    }

    public function reject(Request $request, int $id): RedirectResponse
    {
        $data = $request->validate([
            'rejection_reason' => 'nullable|string|max:300',
        ]);

        VisitBooking::findOrFail($id)->update([
            'status'           => 'rejected',
            'rejection_reason' => $data['rejection_reason'] ?? null,
        ]);

        return back()->with('success', 'Visit rejected.');
    }

    public function complete(int $id): RedirectResponse
    {
        VisitBooking::findOrFail($id)->update(['status' => 'completed']);

        return back()->with('success', 'Visit marked as completed.');
    }

    public function cancel(int $id): RedirectResponse
    {
        VisitBooking::findOrFail($id)->update(['status' => 'cancelled']);

        return back()->with('success', 'Visit cancelled.');
    }
}
