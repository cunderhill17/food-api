<?php

namespace App\Http\Controllers;

use App\Interfaces\MealRepositoryInterface;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;

class MealController extends Controller
{
    private MealRepositoryInterface $mealRepository;

    public function __construct(MealRepositoryInterface $mealRepository) 
    {
        $this->mealRepository = $mealRepository;
    }

    public function index(): JsonResponse 
    {
        return response()->json([
            'data' => $this->mealRepository->getAllMeals()
        ]);
    }
}
