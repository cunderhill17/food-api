<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class IngredientVariant extends Model
{
    public function mealIngredients()
    {
        return $this->hasMany(MealIngredient::class);
    }

    public function ingredient()
    {
        return $this->belongsTo(Ingredient::class);
    }

    public function variant()
    {
        return $this->belongsTo(Variant::class);
    }
}
