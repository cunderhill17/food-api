<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Meal extends Model
{
    public function mealType()
    {
        return $this->belongsTo(MealType::class);
    }

    public function cuisine()
    {
        return $this->belongsTo(Cuisine::class);
    }

    public function instructions()
    {
        return $this->hasMany(Instruction::class);
    }

    public function mealIngredients()
    {
        return $this->hasMany(MealIngredient::class);
    }
}
