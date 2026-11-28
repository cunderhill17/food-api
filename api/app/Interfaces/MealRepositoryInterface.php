<?php

namespace App\Interfaces;

interface MealRepositoryInterface 
{
    public function getAllMeals(int $perPage);
}