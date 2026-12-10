<?php

namespace App\Http\Controllers;

use App\Models\Activity;
use App\Models\ComplianceAssessment;
use App\Models\PlasticItemMeasurement;
use Inertia\Inertia;
use Inertia\Response;

class CampusPerformanceController extends Controller
{
    public function index(): Response
    {
        return Inertia::render('CampusPerformance', [
            'activities' => Activity::query()->select(['id', 'campus', 'activity_date', 'participants'])->get(),
            'measurements' => PlasticItemMeasurement::query()->select(['id', 'campus', 'measured_on', 'item_count', 'weight_grams'])->get(),
            'compliance' => ComplianceAssessment::query()->select(['id', 'campus', 'compliance_rate', 'status_note', 'created_at'])->orderByDesc('created_at')->get(),
            'campuses' => ['Main Campus', 'Tomas Oppus', 'Bontoc', 'San Juan', 'Hinunangan', 'Maasin City'],
        ]);
    }
}
