# Linsi Properties - Drop-in Files

Drop these files into your Laravel project root and they will work immediately.
No file needs to be renamed. The folder structure mirrors your project exactly.

---

## What this replaces

| Old (Nawani)                                       | New (Linsi Properties)                          |
|----------------------------------------------------|--------------------------------------------------|
| platform/frontend/layouts/app.blade.php            | Full SEO: OG, Twitter Card, JSON-LD             |
| platform/frontend/partials/header.blade.php        | Property nav: For Sale / For Rent pills         |
| platform/frontend/partials/topbar.blade.php        | Green topbar, no cart, no currency              |
| platform/frontend/partials/footer.blade.php        | Property-focused footer with area links         |
| platform/frontend/partials/bottom-nav.blade.php    | For Sale / For Rent / Blog / Contact tabs       |
| platform/frontend/home/index.blade.php             | Property homepage with hero, rails, CTA         |
| platform/frontend/about/index.blade.php            | Linsi Properties About page, Ongata Rongai SEO  |
| routes/frontend.php                                | Property routes, removes cart/checkout          |
| app/Http/Controllers/Frontend/HomeController.php   | Property-based home controller                  |
| app/Providers/AppServiceProvider.php               | Removes e-commerce composers                    |

## New files (do not exist yet in your project)

```
platform/frontend/properties/index.blade.php   - Filterable property listing page
platform/frontend/properties/show.blade.php    - Property detail with booking form
platform/frontend/partials/property-card.blade.php - Reusable property card
platform/frontend/mortgage/index.blade.php     - Interactive mortgage calculator

app/Http/Controllers/Frontend/PropertyController.php
app/Models/Property/Property.php
app/Models/Property/PropertyCategory.php
app/Models/Property/PropertySubcategory.php
app/Models/Property/PropertyLabel.php
app/Models/Property/PropertyLocation.php
app/Models/Property/PropertyImage.php
app/Models/Property/PropertyFeature.php
app/Models/Property/PropertyAttribute.php
app/Models/Property/PropertyInquiry.php
app/Models/Property/VisitBooking.php
app/Models/Property/AgentProfile.php
app/Models/Property/County.php
app/Models/Property/Town.php
app/Models/Property/Area.php
app/Models/Property/MortgagePreset.php
```

---

## Images needed in public/images/

Place these two files in your `public/images/` folder:

- `linsi-properties-logo.png`   (your main logo)
- `linsi-properties-icon.png`   (favicon / site icon)
- `linsi-properties-seo-image.jpg`  (1200×630 used for Open Graph / link previews)

---

## User model - add agentProfile relationship

In `app/Models/User.php` add this method:

```php
public function agentProfile()
{
    return $this->hasOne(\App\Models\Property\AgentProfile::class, 'user_id');
}
```

---

## Routes to add to routes/auth.php or web.php

The existing auth routes (login, register, forgot-password) stay unchanged.
The new `routes/frontend.php` already includes all property routes and
removes the cart/checkout/payment routes that are no longer needed.

---

## Clear caches after dropping files

```bash
php artisan view:clear
php artisan config:clear
php artisan cache:clear
```

---

## SEO notes

- Every property detail page sets `og:image` to the property's cover photo,
  so sharing a listing link on WhatsApp or Facebook shows the actual property photo.
- The home page includes FAQ structured data (JSON-LD) answering common property
  questions directly - this targets Answer Engine Optimisation (AEO).
- The About page targets "property for sale Ongata Rongai" and surrounding area keywords.
- Property listing pages generate dynamic titles and meta descriptions based
  on the active filters (type + town + category).
- Property detail pages include RealEstateListing JSON-LD schema.
