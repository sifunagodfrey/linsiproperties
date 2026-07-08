<?php

/* -------------------
   Admin property routes. Listing CRUD plus the supporting taxonomies:
   categories, subcategories, labels, features and locations.
------------------- */

use App\Http\Controllers\Manage\Properties\LocationsController;
use App\Http\Controllers\Manage\Properties\PropertiesController;
use App\Http\Controllers\Manage\Properties\PropertyCategoriesController;
use App\Http\Controllers\Manage\Properties\PropertyFeaturesController;
use App\Http\Controllers\Manage\Properties\PropertyLabelsController;
use App\Http\Controllers\Manage\Properties\PropertySubcategoriesController;
use Illuminate\Support\Facades\Route;

Route::as('manage.')->group(function () {

    Route::prefix('properties')->as('properties.')->group(function () {

        // ---------------
        // Listings - open to agents and admins
        // ---------------
        Route::prefix('listings')->as('listings.')->group(function () {
            Route::get('/',                      [PropertiesController::class, 'index'])->name('index');
            Route::get('/create',                [PropertiesController::class, 'create'])->name('create');
            Route::post('/',                     [PropertiesController::class, 'store'])->name('store');
            Route::get('/{id}/edit',             [PropertiesController::class, 'edit'])->name('edit');
            Route::put('/{id}',                  [PropertiesController::class, 'update'])->name('update');
            Route::post('/{id}/toggle-publish',  [PropertiesController::class, 'togglePublish'])->name('toggle-publish');
            Route::delete('/{id}',               [PropertiesController::class, 'destroy'])->name('destroy');
            Route::delete('/{id}/images/{imageId}', [PropertiesController::class, 'deleteImage'])->name('images.delete');
            Route::post('/{id}/images/{imageId}/cover', [PropertiesController::class, 'setCover'])->name('images.cover');
        });

        // ---------------
        // Taxonomies - admin only
        // ---------------
        Route::middleware('role:super_admin,admin')->group(function () {

            Route::prefix('categories')->as('categories.')->group(function () {
                Route::get('/',          [PropertyCategoriesController::class, 'index'])->name('index');
                Route::post('/',         [PropertyCategoriesController::class, 'store'])->name('store');
                Route::put('/{id}',      [PropertyCategoriesController::class, 'update'])->name('update');
                Route::delete('/{id}',   [PropertyCategoriesController::class, 'destroy'])->name('destroy');
            });

            Route::prefix('subcategories')->as('subcategories.')->group(function () {
                Route::get('/',          [PropertySubcategoriesController::class, 'index'])->name('index');
                Route::post('/',         [PropertySubcategoriesController::class, 'store'])->name('store');
                Route::put('/{id}',      [PropertySubcategoriesController::class, 'update'])->name('update');
                Route::delete('/{id}',   [PropertySubcategoriesController::class, 'destroy'])->name('destroy');
            });

            Route::prefix('labels')->as('labels.')->group(function () {
                Route::get('/',          [PropertyLabelsController::class, 'index'])->name('index');
                Route::post('/',         [PropertyLabelsController::class, 'store'])->name('store');
                Route::put('/{id}',      [PropertyLabelsController::class, 'update'])->name('update');
                Route::delete('/{id}',   [PropertyLabelsController::class, 'destroy'])->name('destroy');
            });

            Route::prefix('features')->as('features.')->group(function () {
                Route::get('/',          [PropertyFeaturesController::class, 'index'])->name('index');
                Route::post('/',         [PropertyFeaturesController::class, 'store'])->name('store');
                Route::put('/{id}',      [PropertyFeaturesController::class, 'update'])->name('update');
                Route::delete('/{id}',   [PropertyFeaturesController::class, 'destroy'])->name('destroy');
            });

            Route::prefix('locations')->as('locations.')->group(function () {
                Route::get('/',                 [LocationsController::class, 'index'])->name('index');
                Route::post('/towns',           [LocationsController::class, 'storeTown'])->name('towns.store');
                Route::put('/towns/{id}',       [LocationsController::class, 'updateTown'])->name('towns.update');
                Route::delete('/towns/{id}',    [LocationsController::class, 'destroyTown'])->name('towns.destroy');
                Route::post('/areas',           [LocationsController::class, 'storeArea'])->name('areas.store');
                Route::delete('/areas/{id}',    [LocationsController::class, 'destroyArea'])->name('areas.destroy');
            });

        });
    });
});
