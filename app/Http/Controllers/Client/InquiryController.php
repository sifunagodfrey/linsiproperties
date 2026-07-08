<?php

/* -------------------
   Client inquiry controller. Lets a logged in visitor see every
   inquiry they have raised and read the agent's replies on each one.
------------------- */

namespace App\Http\Controllers\Client;

use App\Http\Controllers\Controller;
use App\Models\Core\PropertyInquiry;
use Illuminate\Support\Facades\Auth;
use Illuminate\View\View;

class InquiryController extends Controller
{
    public function index(): View
    {
        $inquiries = PropertyInquiry::forUser(Auth::id())
            ->with('property')
            ->latest('created_at')
            ->paginate(10);

        return view('client.inquiries.index', compact('inquiries'));
    }

    public function show(int $id): View
    {
        $inquiry = PropertyInquiry::forUser(Auth::id())
            ->with(['property', 'replies.sender', 'agent'])
            ->findOrFail($id);

        return view('client.inquiries.show', compact('inquiry'));
    }
}
