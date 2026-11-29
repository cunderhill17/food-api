<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Ingredient extends Model
{
    public function ingredientVariants()
    {
        return $this->hasMany(IngredientVariant::class);
    }
}
