<?php

namespace App\Providers;

use App\Interfaces\CuisineRepositoryInterface;
use App\Interfaces\MealRepositoryInterface;
use App\Interfaces\MealTypeRepositoryInterface;
use App\Repositories\CuisineRepository;
use App\Repositories\MealRepository;
use App\Repositories\MealTypeRepository;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;
use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Http\Request;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        $this->app->bind(
            MealRepositoryInterface::class,
            MealRepository::class
        );

        $this->app->bind(
            CuisineRepositoryInterface::class,
            CuisineRepository::class
        );

        $this->app->bind(
            MealTypeRepositoryInterface::class,
            MealTypeRepository::class
        );
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        RateLimiter::for('api', function (Request $request) {
            return [
                Limit::perSecond(15)->by($request->ip()),
                Limit::perMinute(60)->by($request->ip()),
                Limit::perDay(5000),
                Limit::perDay(500)->by($request->ip()),
            ];
        });
    }
}
