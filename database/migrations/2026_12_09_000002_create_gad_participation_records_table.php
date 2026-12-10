<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('gad_participation_records', function (Blueprint $table) {
            $table->id();
            $table->string('campus');
            $table->string('activity_name');
            $table->date('activity_date');
            $table->unsignedInteger('women_count')->default(0);
            $table->unsignedInteger('men_count')->default(0);
            $table->timestamps();
            $table->unique(['campus', 'activity_name', 'activity_date'], 'gad_participation_unique');
            $table->index(['campus', 'activity_date']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('gad_participation_records');
    }
};
