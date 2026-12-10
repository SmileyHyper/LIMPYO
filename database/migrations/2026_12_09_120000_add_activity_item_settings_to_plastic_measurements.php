<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('plastic_item_measurements', function (Blueprint $table): void {
            $table->boolean('included')->default(true)->after('item_count');
            $table->decimal('grams_per_item', 12, 3)->nullable()->after('included');
        });

        DB::table('plastic_item_measurements')
            ->join('activities', 'activities.id', '=', 'plastic_item_measurements.activity_id')
            ->where('activities.status', 'Completed')
            ->where('plastic_item_measurements.item_count', '>', 0)
            ->whereNull('plastic_item_measurements.grams_per_item')
            ->update([
                'plastic_item_measurements.grams_per_item' => DB::raw('plastic_item_measurements.weight_grams / plastic_item_measurements.item_count'),
            ]);

        DB::table('plastic_item_measurements')
            ->where('item_name', 'Plastic water bottles')
            ->where('weight_grams', 125.5)
            ->where('source', 'Measured')
            ->delete();
    }

    public function down(): void
    {
        Schema::table('plastic_item_measurements', function (Blueprint $table): void {
            $table->dropColumn(['included', 'grams_per_item']);
        });
    }
};
