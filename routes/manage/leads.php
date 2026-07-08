<?php

/* -------------------
   Admin leads routes. Inquiries, visit bookings and agent profile
   management.
------------------- */

use App\Http\Controllers\Manage\AgentsController;
use App\Http\Controllers\Manage\BookingsController;
use App\Http\Controllers\Manage\InquiriesController;
use Illuminate\Support\Facades\Route;

Route::as('manage.')->group(function () {

    // ---------------
    // Inquiries
    // ---------------
    Route::prefix('inquiries')->as('inquiries.')->group(function () {
        Route::get('/',                [InquiriesController::class, 'index'])->name('index');
        Route::get('/{id}',            [InquiriesController::class, 'show'])->name('show');
        Route::post('/{id}/reply',     [InquiriesController::class, 'reply'])->name('reply');
        Route::post('/{id}/status',    [InquiriesController::class, 'updateStatus'])->name('status');
        Route::delete('/{id}',         [InquiriesController::class, 'destroy'])->name('destroy');
    });

    // ---------------
    // Visit bookings
    // ---------------
    Route::prefix('bookings')->as('bookings.')->group(function () {
        Route::get('/',                [BookingsController::class, 'index'])->name('index');
        Route::post('/{id}/confirm',   [BookingsController::class, 'confirm'])->name('confirm');
        Route::post('/{id}/reject',    [BookingsController::class, 'reject'])->name('reject');
        Route::post('/{id}/complete',  [BookingsController::class, 'complete'])->name('complete');
        Route::post('/{id}/cancel',    [BookingsController::class, 'cancel'])->name('cancel');
    });

    // ---------------
    // Agents - admin only
    // ---------------
    Route::prefix('agents')->as('agents.')->middleware('role:super_admin,admin')->group(function () {
        Route::get('/',          [AgentsController::class, 'index'])->name('index');
        Route::post('/',         [AgentsController::class, 'store'])->name('store');
        Route::get('/{id}/edit', [AgentsController::class, 'edit'])->name('edit');
        Route::post('/{id}',     [AgentsController::class, 'update'])->name('update');
        Route::delete('/{id}',   [AgentsController::class, 'destroy'])->name('destroy');
    });
});
