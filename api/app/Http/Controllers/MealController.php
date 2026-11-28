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

    public function index(Request $request): JsonResponse 
    {
        $validated = $request->validate([
            'per_page' => 'nullable|integer|min:1|max:100'
        ]);

        $perPage = $validated['per_page'] ?? 15;

        return response()->json(
            $this->mealRepository->getAllMeals($perPage)
        );
    }
}
