<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Variant extends Model
{
    public function ingredientVariants()
    {
        return $this->hasMany(IngredientVariant::class);
    }
}
