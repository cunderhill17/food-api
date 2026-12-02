<?php

namespace App\Http\Controllers;

use App\Interfaces\MealTypeRepositoryInterface;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class MealTypeController extends Controller
{
    private MealTypeRepositoryInterface $mealTypeRepository;

    public function __construct(MealTypeRepositoryInterface $mealTypeRepository)
    {
        $this->mealTypeRepository = $mealTypeRepository;
    }

    public function index(): JsonResponse
    {
        return response()->json(
            $this->mealTypeRepository->getAllMealTypes()
        );
    }

}
