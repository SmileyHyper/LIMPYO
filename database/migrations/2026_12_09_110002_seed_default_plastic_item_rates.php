<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    public function up(): void
    {
        $now = now();
        $defaults = [
            ['Plastic water bottles', 19.8, 1],
            ['Plastic cups', 8.4, 1],
            ['Plastic straws', 0.6, 1],
            ['Plastic stirrers', 1.9, 0],
            ['Bread wrappers', 2.8, 0],
            ['Snack wrappers', 12.3, 1],
            ['Coffee sachets', 4.4, 0],
            ['Plastic lids', 4.2, 1],
            ['Styrofoam boxes', 9.5, 0],
            ['Plastic food containers', 27.9, 0],
            ['Plastic plates', 8.4, 1],
            ['Plastic utensils', 3.8, 1],
            ['Sando bags', 8.17, 0],
            ['Plastic food bags', 2.28, 0],
            ['Condiment sachets', 0.8, 0],
            ['Plastic cling wraps', 0.8, 0],
        ];

        DB::table('plastic_item_rates')->insertOrIgnore(array_map(
            fn (array $rate): array => [
                'item_name' => $rate[0],
                'grams_per_item' => $rate[1],
                'items_per_participant' => $rate[2],
                'created_at' => $now,
                'updated_at' => $now,
            ],
            $defaults,
        ));
    }

    public function down(): void
    {
        // Keep configured rates when rolling back this data migration.
    }
};
