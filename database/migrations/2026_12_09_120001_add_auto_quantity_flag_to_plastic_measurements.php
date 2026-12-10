<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('plastic_item_measurements', function (Blueprint $table): void {
            $table->boolean('auto_calculated')->default(true)->after('included');
        });
    }

    public function down(): void
    {
        Schema::table('plastic_item_measurements', function (Blueprint $table): void {
            $table->dropColumn('auto_calculated');
        });
    }
};
