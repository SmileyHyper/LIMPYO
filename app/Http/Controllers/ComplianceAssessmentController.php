<?php

namespace App\Http\Controllers;

use App\Models\ComplianceAssessment;
use Illuminate\Http\Request;
use Inertia\Inertia;

class ComplianceAssessmentController extends Controller
{
    public function index()
    {
        // Seed default records if empty
        if (ComplianceAssessment::count() === 0) {
            $defaults = [
                ['campus' => 'Main Campus', 'compliance_rate' => 98, 'status_note' => 'Assessment is up to date'],
                ['campus' => 'Tomas Oppus', 'compliance_rate' => 96, 'status_note' => 'Assessment is up to date'],
                ['campus' => 'Bontoc', 'compliance_rate' => 95, 'status_note' => 'Assessment is up to date'],
                ['campus' => 'San Juan', 'compliance_rate' => 94, 'status_note' => '2 findings require action'],
                ['campus' => 'Hinunangan', 'compliance_rate' => 97, 'status_note' => 'Assessment is up to date'],
                ['campus' => 'Maasin City', 'compliance_rate' => 96, 'status_note' => 'Assessment is up to date'],
            ];
            foreach ($defaults as $d) {
                ComplianceAssessment::create($d);
            }
        }

        return Inertia::render('PolicyCompliance', [
            'assessments' => ComplianceAssessment::query()
                ->orderByDesc('created_at')
                ->orderByDesc('id')
                ->get()
                ->unique('campus')
                ->values(),
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'campus' => 'required|string',
            'compliance_rate' => 'required|integer|min:0|max:100',
            'status_note' => 'required|string',
        ]);

        ComplianceAssessment::create($validated);
        return redirect()->back();
    }
}
