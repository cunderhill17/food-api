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
            $table->enum('measurement', [
                'Teaspoon (tsp)', 'Tablespoon (tbsp)', 'Fluid ounce (fl oz)', 'Cup (c)', 'Pint (pt',
                'Quart (qt)', 'Gallon (gal)', 'Milliliter (mL)', 'Litre (L)', "Milligram (mg)", 'Gram (g)',
                'Kilogam (kg)', 'Ounce (oz)', 'Pound (lb)', 'Slice', 'Clove', 'Cube', 'Chunk', 'Stalk', 'Bunch',
                'Single', 'Piece'
            ])
                ->nullable()
                ->after('meal_id');
            $table->decimal('measurement_quantity', 8, 2)->nullable();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('meal_ingredients', function (Blueprint $table) {
            $table->dropColumn('measurement');
            $table->dropColumn('measurement_quantity');
        });
    }
};
