<?php

namespace App\Repositories;

use App\Interfaces\MealRepositoryInterface;
use App\Models\Meal;
use Override;

class MealRepository implements MealRepositoryInterface
{
    public function getAllMeals(int $perPage) 
    {
        return Meal::with(['mealType', 'cuisine'])
            ->paginate($perPage)
            ->through(function ($meal) {
                return [
                    'id' => $meal->id,
                    'name' => $meal->name,
                    'meal_type' => $meal->mealType->name,
                    'cuisine' => $meal->cuisine->name,
                    'portion' => $meal->portions,
                    'slug' => $meal->slug,
                ];
            });
    }

    public function getSingleMeal(string $slug)
    {
        $meal = Meal::with([
            'mealType', 
            'cuisine',
            'instructions'
        ])
            ->where('slug', $slug)
            ->firstOrFail();

        return [
            'id' => $meal->id,
            'name' => $meal->name,
            'meal_type' => $meal->mealType->name,
            'cuisine' => $meal->cuisine->name,
            'portion' => $meal->portions,
            'slug' => $meal->slug,
            'instructions' => $meal->instructions
        ];
    }
}