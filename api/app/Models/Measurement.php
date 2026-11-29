<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Measurement extends Model
{
    public function mealIngredients()
    {
        return $this->hasMany(MealIngredient::class);
    }
}
