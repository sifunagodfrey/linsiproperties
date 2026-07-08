<?php

/* -------------------
   Authentication routes. This site has no customer accounts: the
   public website is open and only staff sign in, through the admin
   login. Only the admin login, two factor step and admin password
   reset are defined here.
------------------- */

use App\Http\Controllers\Auth\AdminLoginController;
use App\Http\Controllers\Manage\Auth\ManageForgotPasswordController;
use Illuminate\Support\Facades\Route;

// ---------------
// Admin login, two factor and password reset, served under /manage.
// ---------------
Route::prefix('manage')->as('manage.auth.')->group(function () {

    Route::middleware('guest')->group(function () {
        Route::get('login', [AdminLoginController::class, 'showLogin'])->name('login');
        Route::post('login', [AdminLoginController::class, 'login'])->name('login.submit');
    });

    // No auth middleware - partial session state guards these routes in the controller
    Route::get('verify-2fa', [AdminLoginController::class, 'showVerify'])->name('verify2fa');
    Route::post('verify-2fa', [AdminLoginController::class, 'verify'])->name('verify2fa.submit');

    // ---------------
    // Admin forgot password - OTP based, three step flow
    // ---------------
    Route::get('forgot-password',          [ManageForgotPasswordController::class, 'showRequest'])  ->name('forgot-password');
    Route::post('forgot-password',         [ManageForgotPasswordController::class, 'sendCode'])     ->name('forgot-password.send');
    Route::get('forgot-password/verify',   [ManageForgotPasswordController::class, 'showVerify'])   ->name('forgot-password.verify');
    Route::post('forgot-password/verify',  [ManageForgotPasswordController::class, 'verifyCode'])   ->name('forgot-password.verify.submit');
    Route::get('forgot-password/reset',    [ManageForgotPasswordController::class, 'showReset'])    ->name('forgot-password.reset');
    Route::post('forgot-password/reset',   [ManageForgotPasswordController::class, 'resetPassword'])->name('forgot-password.reset.submit');

});

// ---------------
// Logout - self contained so it needs no customer auth controller.
// Named "logout" so the admin panel's existing logout buttons work.
// ---------------
Route::post('logout', function (\Illuminate\Http\Request $request) {
    \Illuminate\Support\Facades\Auth::logout();
    $request->session()->invalidate();
    $request->session()->regenerateToken();

    return redirect()->route('manage.auth.login');
})->middleware('auth')->name('logout');
