<?php

/* -------------------
   Web routes entry point. Registers the public home route, then loads
   the admin authentication, admin panel and public frontend route
   groups. This site has no customer accounts, so no client portal
   route group is loaded.
------------------- */

use App\Http\Controllers\Frontend\HomeController;
use Illuminate\Support\Facades\Route;

// Root Homepage - only on main domain, not admin subdomain
if (env('ADMIN_DOMAIN', '') === '' || request()->getHost() !== env('ADMIN_DOMAIN', '')) {
    Route::get('/', [HomeController::class, 'index'])->name('home');
}

// Load Route Groups
require __DIR__.'/auth.php';
require __DIR__.'/manage.php';
require __DIR__.'/frontend.php';
