<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class MealType extends Model
{
    public function Meals()
    {
        return $this->hasMany(Meal::class);
    }
}
