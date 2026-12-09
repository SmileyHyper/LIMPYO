<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('compliance_assessments', function (Blueprint $table) {
            $table->id();
            $table->string('campus');
            $table->integer('compliance_rate'); // e.g. 98%
            $table->string('status_note'); // e.g. "Assessment is up to date"
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('compliance_assessments');
    }
};
