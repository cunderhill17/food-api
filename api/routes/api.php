<?php

use App\Http\Controllers\MealController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('meals', [MealController::class, 'index']);
Route::get('meals/{slug}', [MealController::class, 'show']);
Route::get('search-meals', [MealController::class, 'searchForMeal']);
Route::get('filter-meals', [MealController::class, 'filterMeals']);