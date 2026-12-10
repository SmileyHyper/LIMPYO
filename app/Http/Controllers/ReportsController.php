<?php

namespace App\Http\Controllers;

use App\Models\Activity;
use App\Models\ComplianceAssessment;
use App\Models\GadParticipationRecord;
use App\Models\PlasticItemMeasurement;
use Inertia\Inertia;
use Inertia\Response;

class ReportsController extends Controller
{
    public function index(): Response
    {
        return Inertia::render('Reports', [
            'activities' => Activity::query()->orderByDesc('activity_date')->get(),
            'measurements' => PlasticItemMeasurement::query()
                ->with('activity:id,name')
                ->where('source', 'Estimated')
                ->where('included', true)
                ->where('item_count', '>', 0)
                ->whereHas('activity', fn ($query) => $query->where('status', 'Completed'))
                ->orderByDesc('measured_on')->get(),
            'compliance' => ComplianceAssessment::query()->orderBy('campus')->get(),
            'gadRecords' => GadParticipationRecord::query()->orderByDesc('activity_date')->get(),
            'campuses' => ['Main Campus', 'Tomas Oppus', 'Bontoc', 'San Juan', 'Hinunangan', 'Maasin City'],
        ]);
    }
}
