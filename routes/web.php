<?php

use App\Http\Controllers\ProfileController;
use App\Http\Controllers\ActivityController;
use App\Http\Controllers\ComplianceAssessmentController;
use Illuminate\Support\Facades\Route;
use Inertia\Inertia;

Route::redirect('/', '/login');

Route::get('/dashboard', function () {
    return Inertia::render('Dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    Route::get('/activities', [ActivityController::class, 'index'])->name('activities.index');
    Route::post('/activities', [ActivityController::class, 'store'])->name('activities.store');

    Route::get('/compliance', [ComplianceAssessmentController::class, 'index'])->name('compliance.index');
    Route::post('/compliance', [ComplianceAssessmentController::class, 'store'])->name('compliance.store');

    Route::get('/tracking', fn () => Inertia::render('ModulePage', [
        'title' => 'Single-Use Item Tracking',
        'selected' => 'Single-Use Item Tracking',
        'description' => 'Track single-use food service items and review reductions across university campuses.',
    ]))->name('tracking.index');

    Route::get('/environmental-impact', fn () => Inertia::render('ModulePage', [
        'title' => 'Environmental Impact',
        'selected' => 'Environmental Impact',
        'description' => 'Review waste prevention and the environmental impact of campus activities.',
    ]))->name('environmental-impact.index');

    Route::get('/gad-analytics', fn () => Inertia::render('GadAnalytics', [
        'stats' => ['womenCount' => '7,500', 'menCount' => '5,000', 'total' => '12,500'],
    ]))->name('gad.analytics');

    Route::get('/reports', fn () => Inertia::render('ModulePage', [
        'title' => 'Reports',
        'selected' => 'Reports',
        'description' => 'Prepare and review monitoring and compliance reports for LIMPYO SLSU.',
    ]))->name('reports.index');

    Route::get('/campus-performance', fn () => Inertia::render('ModulePage', [
        'title' => 'Campus Performance',
        'selected' => 'Campus Performance',
        'description' => 'Compare activity and policy performance across SLSU campuses.',
    ]))->name('campus-performance.index');

    Route::get('/gad-import', fn () => Inertia::render('ModulePage', [
        'title' => 'GAD Import',
        'selected' => 'GAD Import',
        'description' => 'Import and review GAD participation data for the university.',
    ]))->name('gad-import.index');
});

Route::middleware('auth')->group(function () {
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
});

require __DIR__.'/auth.php';