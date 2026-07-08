<?php

/* -------------------
   Client portal routes. A logged in visitor can see their own
   inquiries and visit bookings and edit their account details. No
   role restriction is applied here, since a plain registered visitor
   holds no role row in this schema, only staff and agents do.
------------------- */

use App\Http\Controllers\Client\AccountSettingsController;
use App\Http\Controllers\Client\DashboardController;
use App\Http\Controllers\Client\InquiryController;
use App\Http\Controllers\Client\VisitBookingController;
use Illuminate\Support\Facades\Route;

Route::prefix('account')
    ->middleware(['auth', 'remember.session'])
    ->as('client.')
    ->group(function () {

        // -------------------
        // Dashboard
        // -------------------
        Route::get('/dashboard', [DashboardController::class, 'index'])
            ->name('dashboard');

        // -------------------
        // My Inquiries
        // -------------------
        Route::prefix('inquiries')->as('inquiries.')->group(function () {
            Route::get('/', [InquiryController::class, 'index'])->name('index');
            Route::get('/{id}', [InquiryController::class, 'show'])->name('show');
        });

        // -------------------
        // My Visit Bookings
        // -------------------
        Route::get('/visit-bookings', [VisitBookingController::class, 'index'])
            ->name('visit-bookings.index');

        // -------------------
        // Account Settings
        // -------------------
        Route::prefix('settings')->as('settings.')->group(function () {
            Route::get('/account', [AccountSettingsController::class, 'edit'])->name('account');
            Route::post('/account', [AccountSettingsController::class, 'update'])->name('account.update');
        });

    });
