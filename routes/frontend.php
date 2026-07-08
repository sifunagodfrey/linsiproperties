<?php

/* -------------------
   Frontend public routes. Covers the property listing site: home,
   properties, categories, locations, agents, search, about, contact,
   blog, FAQ, mortgage calculator, legal pages and the sitemap.
------------------- */

use App\Http\Controllers\Frontend\AboutController;
use App\Http\Controllers\Frontend\AgentController;
use App\Http\Controllers\Frontend\BlogController;
use App\Http\Controllers\Frontend\ContactController;
use App\Http\Controllers\Frontend\FaqController;
use App\Http\Controllers\Frontend\HomeController;
use App\Http\Controllers\Frontend\LocationController;
use App\Http\Controllers\Frontend\MortgageController;
use App\Http\Controllers\Frontend\PageController;
use App\Http\Controllers\Frontend\PropertyCategoryController;
use App\Http\Controllers\Frontend\PropertyController;
use App\Http\Controllers\Frontend\SearchController;
use App\Http\Controllers\Frontend\SitemapController;
use Illuminate\Support\Facades\Route;

// -------------------
// HOME
// -------------------
Route::get('/', [HomeController::class, 'index'])->name('frontend.home');

// -------------------
// PROPERTIES
// -------------------
Route::get('/properties', [PropertyController::class, 'index'])->name('frontend.properties');
Route::get('/for-sale', [PropertyController::class, 'index'])->defaults('type', 'sale')->name('frontend.for-sale');
Route::get('/for-rent', [PropertyController::class, 'index'])->defaults('type', 'rent')->name('frontend.for-rent');
Route::get('/properties/{slug}', [PropertyController::class, 'show'])->name('frontend.properties.show');
Route::post('/properties/{slug}/inquire', [PropertyController::class, 'inquire'])->name('frontend.properties.inquire');

// -------------------
// PROPERTY CATEGORIES
// -------------------
Route::get('/property-types', [PropertyCategoryController::class, 'index'])->name('frontend.property-categories');
Route::get('/property-types/{slug}', [PropertyCategoryController::class, 'show'])->name('frontend.property-categories.show');

// -------------------
// LOCATIONS
// -------------------
Route::get('/locations', [LocationController::class, 'index'])->name('frontend.locations');
Route::get('/locations/{slug}', [LocationController::class, 'show'])->name('frontend.locations.show');

// -------------------
// AGENTS
// -------------------
Route::get('/agents', [AgentController::class, 'index'])->name('frontend.agents');
Route::get('/agents/{slug}', [AgentController::class, 'show'])->name('frontend.agents.show');

// -------------------
// SEARCH
// -------------------
Route::get('/search', [SearchController::class, 'index'])->name('frontend.search');
Route::get('/search/suggestions', [SearchController::class, 'suggestions'])->name('frontend.search.suggestions');

// -------------------
// MORTGAGE CALCULATOR
// -------------------
Route::get('/mortgage-calculator', [MortgageController::class, 'index'])->name('frontend.mortgage-calculator');

// -------------------
// BLOG
// -------------------
Route::get('/blog', [BlogController::class, 'index'])->name('frontend.blog');
Route::get('/blog/{slug}', [BlogController::class, 'show'])->name('frontend.blog.show');

// -------------------
// ABOUT / CONTACT / FAQ
// -------------------
Route::get('/about', [AboutController::class, 'index'])->name('frontend.about');
Route::get('/contact', [ContactController::class, 'index'])->name('frontend.contact');
Route::post('/contact', [ContactController::class, 'store'])->name('frontend.contact.store');
Route::get('/faq', [FaqController::class, 'index'])->name('frontend.faq');

// -------------------
// LEGAL AND OTHER STATIC PAGES (su_pages)
// -------------------
Route::get('/terms-conditions', fn () => app(PageController::class)->show('terms-and-conditions'))
    ->name('frontend.terms');

Route::get('/privacy-policy', fn () => app(PageController::class)->show('privacy-policy'))
    ->name('frontend.privacy-policy.public');

Route::get('/cookie-policy', fn () => app(PageController::class)->show('cookie-policy'))
    ->name('frontend.cookie-policy');

Route::get('/pages/{slug}', [PageController::class, 'show'])->name('frontend.pages.show');

// -------------------
// SITEMAP
// -------------------
Route::get('/sitemap.xml', [SitemapController::class, 'index'])->name('frontend.sitemap');
