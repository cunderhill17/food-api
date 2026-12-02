<?php

namespace App\Repositories;

use App\Interfaces\CuisineRepositoryInterface;
use App\Models\Cuisine;

class CuisineRepository implements CuisineRepositoryInterface
{
    public function getAllCuisines()
    {
        $cuisine = Cuisine::all();

        $cuisineObject = $cuisine->map(function ($item) {
            return [
                'id' => $item->id,
                'cuisine' => $item->name
            ];
        }); 

        return $cuisineObject;
    }
}