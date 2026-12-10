<?php

namespace App\Http\Controllers;

use App\Models\Activity;
use App\Models\GadParticipationRecord;
use App\Models\PlasticItemMeasurement;
use Inertia\Inertia;
use Inertia\Response;

class GadAnalyticsController extends Controller
{
    public function index(): Response
    {
        $estimatedWeights = PlasticItemMeasurement::query()
            ->selectRaw('activity_id, SUM(weight_grams) as estimated_weight_grams')
            ->where('source', 'Estimated')
            ->where('included', true)
            ->where('item_count', '>', 0)
            ->whereNotNull('activity_id')
            ->whereHas('activity', fn ($query) => $query->where('status', 'Completed'))
            ->groupBy('activity_id')
            ->pluck('estimated_weight_grams', 'activity_id');

        $activityRecords = Activity::query()
            ->select(['id', 'name', 'campus', 'activity_date', 'participants', 'women_count', 'men_count', 'status'])
            ->orderByDesc('activity_date')
            ->get()
            ->map(fn (Activity $activity): array => [
                'id' => 'activity-'.$activity->id,
                'campus' => $activity->campus,
                'activity_name' => $activity->name,
                'activity_date' => $activity->activity_date,
                'participants' => $activity->participants,
                'women_count' => $activity->women_count,
                'men_count' => $activity->men_count,
                'status' => $activity->status,
                'estimated_plastic_weight_grams' => $activity->status === 'Completed'
                    ? (float) ($estimatedWeights->get($activity->id) ?? 0)
                    : null,
            ]);

        $activityKeys = $activityRecords->mapWithKeys(fn (array $record): array => [
            $this->recordKey($record['campus'], $record['activity_name'], $record['activity_date']) => true,
        ]);

        $importedRecords = GadParticipationRecord::query()
            ->select(['id', 'campus', 'activity_name', 'activity_date', 'women_count', 'men_count'])
            ->orderByDesc('activity_date')
            ->get()
            ->reject(fn (GadParticipationRecord $record): bool => $activityKeys->has(
                $this->recordKey($record->campus, $record->activity_name, $record->activity_date->format('Y-m-d'))
            ))
            ->map(fn (GadParticipationRecord $record): array => [
                'id' => 'import-'.$record->id,
                'campus' => $record->campus,
                'activity_name' => $record->activity_name,
                'activity_date' => $record->activity_date->format('Y-m-d'),
                'participants' => (int) $record->women_count + (int) $record->men_count,
                'women_count' => $record->women_count,
                'men_count' => $record->men_count,
            ]);

        return Inertia::render('GadAnalytics', [
            'records' => $activityRecords->concat($importedRecords)->sortByDesc('activity_date')->values(),
            'campuses' => ['Main Campus', 'Tomas Oppus', 'Bontoc', 'San Juan', 'Hinunangan', 'Maasin City'],
        ]);
    }

    private function recordKey(string $campus, string $activity, string $date): string
    {
        return mb_strtolower(trim($campus).'|'.trim($activity).'|'.$date);
    }
}
