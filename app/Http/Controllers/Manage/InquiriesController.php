<?php

/* -------------------
   Admin inquiry controller. Lists every lead captured from the
   public site, lets staff read a thread, reply to the sender and
   update the inquiry status.
------------------- */

namespace App\Http\Controllers\Manage;

use App\Http\Controllers\Controller;
use App\Models\Core\InquiryReply;
use App\Models\Core\PropertyInquiry;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class InquiriesController extends Controller
{
    public function index(Request $request): View
    {
        $query = PropertyInquiry::with('property');

        if ($request->filled('status')) {
            $query->where('status', $request->status);
        }

        if ($request->filled('type')) {
            $query->where('inquiry_type', $request->type);
        }

        $inquiries = $query->latest('created_at')->paginate(20)->withQueryString();

        return view('manage.inquiries.index', compact('inquiries'));
    }

    public function show(int $id): View
    {
        $inquiry = PropertyInquiry::with(['property', 'replies.sender', 'agent', 'visitBooking'])
            ->findOrFail($id);

        // ---------------
        // Mark as read the first time it is opened
        // ---------------
        if ($inquiry->status === 'new') {
            $inquiry->update(['status' => 'read', 'is_read' => true]);
        }

        return view('manage.inquiries.show', compact('inquiry'));
    }

    public function reply(Request $request, int $id): RedirectResponse
    {
        $inquiry = PropertyInquiry::findOrFail($id);

        $data = $request->validate([
            'message' => 'required|string|max:3000',
        ]);

        InquiryReply::create([
            'inquiry_id' => $inquiry->id,
            'sender_id'  => auth()->id(),
            'message'    => $data['message'],
            'created_at' => now(),
        ]);

        $inquiry->update(['status' => 'replied']);

        return back()->with('success', 'Reply saved to the thread.');
    }

    public function updateStatus(Request $request, int $id): RedirectResponse
    {
        $inquiry = PropertyInquiry::findOrFail($id);

        $data = $request->validate([
            'status' => 'required|in:new,read,replied,closed',
        ]);

        $inquiry->update(['status' => $data['status']]);

        return back()->with('success', 'Inquiry status updated.');
    }

    public function destroy(int $id): RedirectResponse
    {
        PropertyInquiry::findOrFail($id)->delete();

        return redirect()->route('manage.inquiries.index')
            ->with('success', 'Inquiry deleted.');
    }
}
