<?php

namespace App\Repositories;

use App\Interfaces\MealTypeRepositoryInterface;
use App\Models\MealType;

class MealTypeRepository implements MealTypeRepositoryInterface
{
    public function getAllMealTypes()
    {
        $mealType = MealType::all();

        $mealTypeObject = $mealType->map(function ($item) {
            return [
                'id' => $item->id,
                'meal_type' => $item->name
            ];
        }); 

        return $mealTypeObject;
    }
}