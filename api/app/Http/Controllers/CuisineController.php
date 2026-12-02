<?php

namespace App\Http\Controllers;

use App\Interfaces\CuisineRepositoryInterface;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class CuisineController extends Controller
{
    private CuisineRepositoryInterface $cuisineRepository;

    public function __construct(CuisineRepositoryInterface $cuisineRepository) 
    {
        $this->cuisineRepository = $cuisineRepository;
    }

    public function index(): JsonResponse
    {
        return response()->json(
            $this->cuisineRepository->getAllCuisines()
        );
    }

}
