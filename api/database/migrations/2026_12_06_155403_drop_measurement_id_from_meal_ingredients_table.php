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
        Schema::table('meal_ingredients', function (Blueprint $table) {
            $table->dropConstrainedForeignId('measurement_id');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('meal_ingredients', function (Blueprint $table) {
            $table->foreignId('measurement_id')->nullable()->constrained()->nullOnDelete();
        });
    }
};
