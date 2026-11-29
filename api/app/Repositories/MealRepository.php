<?php

namespace App\Repositories;

use App\Interfaces\MealRepositoryInterface;
use App\Models\Meal;
use Illuminate\Pagination\LengthAwarePaginator;
use Override;

class MealRepository implements MealRepositoryInterface
{
    public function getAllMeals(int $perPage): LengthAwarePaginator 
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

    public function getSingleMeal(string $slug): array
    {
        $meal = Meal::with([
            'mealType', 
            'cuisine',
            'instructions',
            'mealIngredients.measurement',
            'mealIngredients.ingredientVariant'
        ])
            ->where('slug', $slug)
            ->firstOrFail();

        $mealObject = [
            'id' => $meal->id,
            'name' => $meal->name,
            'meal_type' => $meal->mealType?->name,
            'cuisine' => $meal->cuisine?->name,
            'portion' => $meal->portions,
            'slug' => $meal->slug,
            'instructions' => $meal->instructions->map(function ($item) {
                return [
                    'id' => $item->id,
                    'order' => $item->order,
                    'instruction' => $item->description,
                ];
            }),
            'meal_ingredients' => $meal->mealIngredients->map(function ($item) {
                return [
                    'id' => $item->id,
                    'quantity' => $item->quantity,
                    'measurement' => $item->measurement?->name,
                    'ingredient_variant' => $item->ingredientVariant?->variant?->name,
                    'ingredient' => $item->ingredientVariant?->ingredient?->name,
                ];
            }),
        ];

        return $mealObject;
    }

    public function searchMeals(string $searchString): LengthAwarePaginator
    {
        $searchQuery = $searchString . '*';

        $meal = Meal::with(['mealType', 'cuisine'])
            ->whereFullText('name', $searchQuery, ['mode' => 'boolean'])
            ->paginate()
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

        return $meal;
    }
}