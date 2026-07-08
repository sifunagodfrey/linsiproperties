<?php

/* -------------------
   Frontend property controller. Handles the main property listing
   page with its filters, the single property detail page with view
   counting and related listings, and the inquiry or schedule a visit
   form submitted from a property page.
------------------- */

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Core\Area;
use App\Models\Core\County;
use App\Models\Core\Property;
use App\Models\Core\PropertyCategory;
use App\Models\Core\PropertyInquiry;
use App\Models\Core\PropertyLabel;
use App\Models\Core\PropertySubcategory;
use App\Models\Core\Town;
use App\Models\Core\VisitBooking;
use App\Services\PropertyMailService;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class PropertyController extends Controller
{
    // ---------------
    // Property listing page with filters
    // ---------------
    public function index(Request $request): View
    {
        // ---------------
        // Resolves both an explicit ?type= query value and the route
        // default set by the /for-sale and /for-rent shortcut routes,
        // since request()->filled() alone does not see route defaults.
        // ---------------
        $type = $request->input('type', $request->route('type'));

        $query = Property::active()->with(['images', 'category', 'subcategory', 'label', 'location.town', 'location.county']);

        if (in_array($type, ['sale', 'rent'], true)) {
            $query->where('listing_type', $type);
        }

        if ($request->filled('category')) {
            $query->whereHas('category', fn ($q) => $q->where('slug', $request->category));
        }

        if ($request->filled('subcategory')) {
            $query->whereHas('subcategory', fn ($q) => $q->where('slug', $request->subcategory));
        }

        if ($request->filled('town')) {
            $query->whereHas('location.town', fn ($q) => $q->where('slug', $request->town));
        }

        if ($request->filled('county')) {
            $query->whereHas('location.county', fn ($q) => $q->where('slug', $request->county));
        }

        if ($request->filled('bedrooms')) {
            $query->where('bedrooms', '>=', (int) $request->bedrooms);
        }

        if ($request->filled('min_price')) {
            $query->where('price', '>=', (float) $request->min_price);
        }

        if ($request->filled('max_price')) {
            $query->where('price', '<=', (float) $request->max_price);
        }

        if ($request->filled('q')) {
            $term = $request->q;
            $query->where(function ($qq) use ($term) {
                $qq->where('title', 'like', "%{$term}%")
                    ->orWhere('description', 'like', "%{$term}%");
            });
        }

        match ($request->get('sort', 'latest')) {
            'price_asc'  => $query->orderBy('price'),
            'price_desc' => $query->orderByDesc('price'),
            'oldest'     => $query->oldest('published_at'),
            default      => $query->latest('published_at'),
        };

        $properties = $query->paginate(12)->withQueryString();

        $categories    = PropertyCategory::activeOrdered()->get();
        $subcategories = $request->filled('category')
            ? PropertySubcategory::activeOrdered()->whereHas('category', fn ($q) => $q->where('slug', $request->category))->get()
            : collect();
        $towns  = Town::orderBy('name')->get();
        $labels = PropertyLabel::active()->get();

        return view('frontend.properties.index', compact('properties', 'categories', 'subcategories', 'towns', 'labels'));
    }

    // ---------------
    // Single property page
    // ---------------
    public function show(string $slug): View
    {
        $property = Property::active()
            ->with(['images', 'attributes', 'features', 'category', 'subcategory', 'label', 'location.town', 'location.county', 'location.area', 'agent', 'agentProfile'])
            ->where('slug', $slug)
            ->firstOrFail();

        $property->increment('views_count');

        $related = Property::active()
            ->with(['images', 'category', 'location.town', 'location.county'])
            ->where('id', '!=', $property->id)
            ->where(function ($q) use ($property) {
                $q->where('category_id', $property->category_id);
                if ($property->location?->town_id) {
                    $q->orWhereHas('location', fn ($lq) => $lq->where('town_id', $property->location->town_id));
                }
            })
            ->latest('published_at')
            ->limit(4)
            ->get();

        return view('frontend.properties.show', compact('property', 'related'));
    }

    // ---------------
    // Submit a general inquiry or a schedule a visit request from the
    // property detail page.
    // ---------------
    public function inquire(Request $request, string $slug, PropertyMailService $mailer): RedirectResponse
    {
        $property = Property::active()->where('slug', $slug)->firstOrFail();

        $rules = [
            'name'          => 'required|string|max:150',
            'email'         => 'required|email|max:200',
            'phone'         => 'nullable|string|max:30',
            'message'       => 'nullable|string|max:2000',
            'inquiry_type'  => 'required|in:general,schedule_visit',
        ];

        if ($request->inquiry_type === 'schedule_visit') {
            $rules['visit_date'] = 'required|date|after_or_equal:today';
            $rules['visit_time'] = 'required';
        }

        $validated = $request->validate($rules);

        $inquiry = PropertyInquiry::create([
            'property_id'   => $property->id,
            'agent_id'      => $property->agent_id,
            'sender_name'   => $validated['name'],
            'sender_email'  => $validated['email'],
            'sender_phone'  => $validated['phone'] ?? null,
            'message'       => $validated['message'] ?? null,
            'inquiry_type'  => $validated['inquiry_type'],
            'status'        => 'new',
            'is_read'       => false,
            'user_id'       => auth()->id(),
            'created_at'    => now(),
        ]);

        $mailer->sendInquiryConfirmation($inquiry);
        $mailer->sendAgentInquiryAlert($inquiry);

        if ($validated['inquiry_type'] === 'schedule_visit') {
            $booking = VisitBooking::create([
                'inquiry_id'    => $inquiry->id,
                'property_id'   => $property->id,
                'agent_id'      => $property->agent_id,
                'visitor_name'  => $validated['name'],
                'visitor_email' => $validated['email'],
                'visitor_phone' => $validated['phone'] ?? null,
                'visit_date'    => $validated['visit_date'],
                'visit_time'    => $validated['visit_time'],
                'status'        => 'pending',
            ]);

            $mailer->sendVisitBookingConfirmation($booking);

            return redirect()->route('frontend.properties.show', $property->slug)
                ->with('success', 'Your visit request has been received. We will confirm your slot shortly.');
        }

        return redirect()->route('frontend.properties.show', $property->slug)
            ->with('success', 'Your message has been sent. An agent will get back to you shortly.');
    }
}
