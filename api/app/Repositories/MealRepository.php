<?php

namespace App\Repositories;

use App\Interfaces\MealRepositoryInterface;
use App\Models\Meal;

class MealRepository implements MealRepositoryInterface
{
    public function getAllMeals() 
    {
        return Meal::all();
    }
}