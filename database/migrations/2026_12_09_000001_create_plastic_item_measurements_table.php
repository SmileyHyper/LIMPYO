<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('plastic_item_measurements', function (Blueprint $table) {
            $table->id();
            $table->string('item_name');
            $table->string('campus');
            $table->unsignedInteger('item_count');
            $table->decimal('weight_grams', 12, 2);
            $table->date('measured_on');
            $table->timestamps();
            $table->index(['campus', 'measured_on']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('plastic_item_measurements');
    }
};
