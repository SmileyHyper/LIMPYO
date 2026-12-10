<?php

use App\Http\Controllers\ActivityController;
use App\Http\Controllers\CampusPerformanceController;
use App\Http\Controllers\ComplianceAssessmentController;
use App\Http\Controllers\GadAnalyticsController;
use App\Http\Controllers\GadImportController;
use App\Http\Controllers\PlasticItemMeasurementController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\ReportsController;
use App\Models\Activity;
use App\Models\PlasticItemMeasurement;
use Illuminate\Support\Facades\Route;
use Inertia\Inertia;

Route::redirect('/', '/login');

Route::get('/dashboard', function () {
    return Inertia::render('Dashboard', [
        'activities' => Activity::query()->orderByDesc('activity_date')->get(),
        'measurements' => PlasticItemMeasurement::query()
            ->where('source', 'Estimated')->where('included', true)->where('item_count', '>', 0)
            ->whereHas('activity', fn ($query) => $query->where('status', 'Completed'))
            ->get(),
    ]);
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/activities', [ActivityController::class, 'index'])->name('activities.index');
    Route::post('/activities', [ActivityController::class, 'store'])->name('activities.store');
    Route::put('/activities/{activity}', [ActivityController::class, 'update'])->name('activities.update');
    Route::delete('/activities/{activity}', [ActivityController::class, 'destroy'])->name('activities.destroy');

    Route::get('/compliance', [ComplianceAssessmentController::class, 'index'])->name('compliance.index');
    Route::post('/compliance', [ComplianceAssessmentController::class, 'store'])->name('compliance.store');

    Route::get('/tracking', [PlasticItemMeasurementController::class, 'index'])->name('tracking.index');
    Route::post('/tracking/plastic-weight-rates', [PlasticItemMeasurementController::class, 'storeRates'])->name('tracking.plastic-weight-rates.store');

    Route::get('/environmental-impact', fn () => Inertia::render('ModulePage', [
        'title' => 'Environmental Impact',
        'selected' => 'Environmental Impact',
        'description' => 'Estimated plastic waste prevented through completed campus activities.',
        'measurements' => PlasticItemMeasurement::query()
            ->where('source', 'Estimated')->where('included', true)->where('item_count', '>', 0)
            ->whereHas('activity', fn ($query) => $query->where('status', 'Completed'))
            ->get(),
    ]))->name('environmental-impact.index');

    Route::get('/gad-analytics', [GadAnalyticsController::class, 'index'])->name('gad.analytics');

    Route::get('/reports', [ReportsController::class, 'index'])->name('reports.index');

    Route::get('/campus-performance', [CampusPerformanceController::class, 'index'])->name('campus-performance.index');

    Route::middleware('can:manage-gad-import')->group(function (): void {
        Route::get('/gad-import', [GadImportController::class, 'index'])->name('gad-import.index');
        Route::post('/gad-import/preview', [GadImportController::class, 'preview'])->name('gad-import.preview');
        Route::post('/gad-import/confirm', [GadImportController::class, 'store'])->name('gad-import.store');
    });
});

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__.'/auth.php';
