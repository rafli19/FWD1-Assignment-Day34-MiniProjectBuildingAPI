<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\MovieController;
use App\Http\Controllers\Api\MovieCategoryController;

// Movie Routes
Route::prefix('movies')->group(function () {
    Route::get('/', [MovieController::class, 'index']);
    Route::get('/{id}', [MovieController::class, 'show']);
    Route::post('/', [MovieController::class, 'store']);
    Route::put('/{id}', [MovieController::class, 'update']);
    Route::delete('/{id}', [MovieController::class, 'destroy']);
});

// Category Routes
Route::prefix('categories')->group(function () {
    Route::get('/', [MovieCategoryController::class, 'index']);
    Route::get('/{id}', [MovieCategoryController::class, 'show']);
    Route::post('/', [MovieCategoryController::class, 'store']);
    Route::put('/{id}', [MovieCategoryController::class, 'update']);
    Route::delete('/{id}', [MovieCategoryController::class, 'destroy']);
});