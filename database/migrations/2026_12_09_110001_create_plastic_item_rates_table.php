<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('plastic_item_rates', function (Blueprint $table): void {
            $table->id();
            $table->string('item_name')->unique();
            $table->decimal('grams_per_item', 12, 3)->default(0);
            $table->unsignedInteger('items_per_participant')->default(0);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('plastic_item_rates');
    }
};
