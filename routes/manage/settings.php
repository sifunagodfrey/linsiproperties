<?php

/* -------------------
   Admin settings routes. Site identity, contact details, mortgage
   defaults and outgoing email configuration. Admin only.
------------------- */

use App\Http\Controllers\Manage\SettingsController;
use Illuminate\Support\Facades\Route;

Route::as('manage.')->middleware('role:super_admin,admin')->group(function () {

    Route::prefix('settings')->as('settings.')->group(function () {
        Route::get('/',            [SettingsController::class, 'index'])->name('index');
        Route::post('/',           [SettingsController::class, 'update'])->name('update');
        Route::post('/email',      [SettingsController::class, 'updateEmail'])->name('email.update');
    });
});
