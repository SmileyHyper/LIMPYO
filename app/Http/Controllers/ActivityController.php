<?php

namespace App\Http\Controllers;

use App\Models\Activity;
use App\Models\PlasticItemRate;
use App\Services\PlasticWeightEstimator;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;
use Inertia\Inertia;

class ActivityController extends Controller
{
    public function index()
    {
        return Inertia::render('ActivityMonitoring', [
            'activities' => Activity::query()
                ->with(['plasticMeasurements' => fn ($query) => $query->where('source', 'Estimated')])
                ->orderByDesc('activity_date')->orderByDesc('id')->get(),
            'plasticRates' => PlasticItemRate::query()->whereIn('item_name', PlasticWeightEstimator::ITEMS)->get(),
        ]);
    }

    public function store(Request $request, PlasticWeightEstimator $estimator)
    {
        $validated = $request->validate([
            'name' => 'required|string',
            'campus' => 'required|string',
            'activity_date' => 'required|date',
            'women_count' => 'required|integer|min:0',
            'men_count' => 'required|integer|min:0',
            'status' => ['required', 'string', 'in:Scheduled,In review,Completed'],
            'plastic_items' => ['required', 'array', 'size:'.count(PlasticWeightEstimator::ITEMS)],
            'plastic_items.*.item_name' => ['required', 'string', 'in:'.implode(',', PlasticWeightEstimator::ITEMS), 'distinct'],
            'plastic_items.*.included' => ['required', 'boolean'],
            'plastic_items.*.auto_calculated' => ['required', 'boolean'],
            'plastic_items.*.item_count' => ['required', 'integer', 'min:0', 'max:100000000'],
        ]);

        $plasticItems = $validated['plastic_items'];
        unset($validated['plastic_items']);
        $validated['participants'] = null;

        $activity = Activity::create($validated);
        $estimator->syncForActivity($activity, $plasticItems);

        return redirect()->back();
    }

    public function destroy(Activity $activity): RedirectResponse
    {
        $activity->delete();

        return redirect()->back();
    }

    public function update(Request $request, Activity $activity, PlasticWeightEstimator $estimator): RedirectResponse
    {
        $validated = $request->validate([
            'name' => 'required|string',
            'campus' => 'required|string',
            'activity_date' => 'required|date',
            'women_count' => ['nullable', 'integer', 'min:0'],
            'men_count' => ['nullable', 'integer', 'min:0'],
            'status' => ['required', 'string', 'in:Scheduled,In review,Completed'],
            'plastic_items' => ['required', 'array', 'size:'.count(PlasticWeightEstimator::ITEMS)],
            'plastic_items.*.item_name' => ['required', 'string', 'in:'.implode(',', PlasticWeightEstimator::ITEMS), 'distinct'],
            'plastic_items.*.included' => ['required', 'boolean'],
            'plastic_items.*.auto_calculated' => ['required', 'boolean'],
            'plastic_items.*.item_count' => ['required', 'integer', 'min:0', 'max:100000000'],
        ]);

        $plasticItems = $validated['plastic_items'];
        unset($validated['plastic_items']);

        $hasWomen = $request->filled('women_count');
        $hasMen = $request->filled('men_count');
        if ($hasWomen !== $hasMen) {
            throw ValidationException::withMessages([
                ($hasWomen ? 'men_count' : 'women_count') => 'Enter both counts, or leave both blank to keep sex unrecorded.',
            ]);
        }

        if ($hasWomen && $hasMen) {
            $validated['participants'] = null;
        } elseif ($activity->women_count !== null || $activity->men_count !== null) {
            throw ValidationException::withMessages([
                'women_count' => 'Enter both counts for this activity.',
            ]);
        } else {
            unset($validated['women_count'], $validated['men_count']);
        }

        $activity->update($validated);
        $estimator->syncForActivity($activity->refresh(), $plasticItems);

        return redirect()->back();
    }
}
