<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class MealIngredient extends Model
{
    public function meal()
    {
        return $this->belongsTo(Meal::class);
    }

    public function measurement()
    {
        return $this->belongsTo(Measurement::class);
    }

    public function ingredientVariant()
    {
        return $this->belongsTo(IngredientVariant::class);
    }
}
