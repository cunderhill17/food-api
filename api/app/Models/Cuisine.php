<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Cuisine extends Model
{
    public function Meals()
    {
        return $this->hasMany(Meal::class);
    }
}
