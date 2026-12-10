<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('plastic_item_measurements', function (Blueprint $table): void {
            $table->string('source', 16)->default('Measured')->after('weight_grams');
            $table->foreignId('activity_id')->nullable()->after('source')->constrained()->cascadeOnDelete();
            $table->decimal('weight_grams', 14, 3)->change();
            $table->unique(['activity_id', 'item_name'], 'plastic_measurement_activity_item_unique');
        });
    }

    public function down(): void
    {
        Schema::table('plastic_item_measurements', function (Blueprint $table): void {
            $table->dropUnique('plastic_measurement_activity_item_unique');
            $table->dropConstrainedForeignId('activity_id');
            $table->dropColumn('source');
            $table->decimal('weight_grams', 12, 2)->change();
        });
    }
};
