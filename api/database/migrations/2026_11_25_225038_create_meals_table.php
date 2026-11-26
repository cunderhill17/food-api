<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('meals', function (Blueprint $table) {
            $table->id();
            $table->foreignId("cuisine_id")->constrained()->cascadeOnDelete();
            $table->foreignId("meal_type_id")->constrained()->cascadeOnDelete();
            $table->string('name');
            $table->string('prep_time')->nullable();
            $table->string('cook_time')->nullable();
            $table->string('portions')->nullable();
            $table->string('image')->nullable();
            $table->string('slug');
            $table->timestamps();
            $table->fullText(['name']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('meals');
    }
};
