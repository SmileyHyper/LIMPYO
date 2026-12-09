<?php

namespace App\Http\Controllers;

use App\Models\Activity;
use Illuminate\Http\Request;
use Inertia\Inertia;

class ActivityController extends Controller
{
    public function index()
    {
        return Inertia::render('ActivityMonitoring', [
            'activities' => Activity::all()
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string',
            'campus' => 'required|string',
            'activity_date' => 'required|date',
            'participants' => 'integer',
            'status' => 'required|string',
        ]);

        Activity::create($validated);
        return redirect()->back();
    }
}
