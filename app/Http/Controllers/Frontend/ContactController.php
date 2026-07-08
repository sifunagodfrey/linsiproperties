<?php

/* -------------------
   Frontend contact controller. Renders the Contact Us page and sends
   general (not property specific) submissions straight to the site
   mailbox, with a confirmation copy back to the sender.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Services\PropertyMailService;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class ContactController extends Controller
{
    // ---------------
    // Contact page view
    // ---------------
    public function index(): View
    {
        return view('frontend.contact.index');
    }

    // ---------------
    // Save and forward the general contact message.
    // Captcha answer: 4 + 7 = 11
    // ---------------
    public function store(Request $request, PropertyMailService $mailer): RedirectResponse
    {
        $validated = $request->validate([
            'name'    => 'required|string|max:150',
            'email'   => 'required|email|max:200',
            'phone'   => 'nullable|string|max:30',
            'message' => 'required|string|max:3000',
            'captcha' => 'required|integer|in:11',
        ], [
            'captcha.in' => 'Incorrect answer to the spam check. Please try again.',
        ]);

        $mailer->sendContactNotification(
            $validated['name'],
            $validated['email'],
            $validated['phone'] ?? null,
            $validated['message']
        );

        return redirect()->back()->with('success', 'Your message has been sent. We will get back to you within 1 to 2 business days.');
    }
}
