<?php

/* -------------------
   Admin portal entry point. Loads the dashboard, the property
   management modules, the leads modules (inquiries, bookings,
   agents), the content modules (blog, pages, FAQs, sliders) and
   settings. Access is limited to staff roles; the property and lead
   modules are open to agents too, while category, label, location
   and settings management stay admin only.
------------------- */

use App\Http\Controllers\Manage\DashboardController;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;

// ---------------
// Root /manage redirect
// ---------------
Route::prefix('manage')->group(function () {
    Route::get('/', function () {
        if (Auth::check()) {
            return redirect()->route('manage.dashboard.index');
        }
        return redirect()->route('manage.auth.login');
    });
});

// ---------------
// Admin portal. Agents, admins and super admins may enter; finer
// grained restrictions are applied on individual route groups below.
// ---------------
Route::prefix('manage')
    ->middleware(['auth', 'role:super_admin,admin,agent', 'remember.session'])
    ->group(function () {

        // Dashboard
        require __DIR__ . '/manage/dashboard.php';

        // Property listing modules (properties, categories, labels, etc)
        require __DIR__ . '/manage/properties.php';

        // Leads: inquiries, visit bookings, agents
        require __DIR__ . '/manage/leads.php';

        // Content: blog, pages, FAQs, homepage sliders
        require __DIR__ . '/manage/blogs.php';
        require __DIR__ . '/manage/content.php';

        // Settings (admin only - enforced inside the file)
        require __DIR__ . '/manage/settings.php';
    });
