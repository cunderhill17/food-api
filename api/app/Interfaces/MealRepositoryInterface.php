<?php

namespace App\Interfaces;

interface MealRepositoryInterface 
{
    public function getAllMeals(int $perPage);
    public function getSingleMeal(string $slug);
    public function searchMeals(string $searchString);
    public function filterMeals(array $filterList);
}