<?php

namespace App\Http\Controllers;

use App\Interfaces\MealRepositoryInterface;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Validator;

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

    public function show(string $slug): JsonResponse
    {
        $validate = Validator::make(
            ['slug' => $slug],
            [ 'slug' => ['required', 'string', 'max:255']],
        );

        if ($validate->fails()) {
            return response()->json([
                'success' => false,
                'errors' => $validate->errors(),
            ], 422);
        }

        return response()->json(
            $this->mealRepository->getSingleMeal($slug)
        );
    }

    public function searchForMeal(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'search' => 'required|string|max:100'
        ]);

        $validatedSearch = $validated['search'];

        return response()->json(
            $this->mealRepository->searchMeals($validatedSearch)
        );
    }

    public function filterMeals(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'cuisine'  => 'nullable|string|max:100',
            'mealType' => 'nullable|string|max:100',
        ]);

        return response()->json(
            $this->mealRepository->filterMeals($validated)
        );
    }
}
