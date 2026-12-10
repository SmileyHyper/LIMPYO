<?php

namespace App\Services;

use App\Models\Activity;
use App\Models\PlasticItemMeasurement;
use App\Models\PlasticItemRate;
use Illuminate\Support\Facades\DB;

class PlasticWeightEstimator
{
    public const ITEMS = [
        'Plastic water bottles', 'Plastic cups', 'Plastic straws', 'Plastic stirrers',
        'Bread wrappers', 'Snack wrappers', 'Coffee sachets', 'Plastic lids',
        'Styrofoam boxes', 'Plastic food containers', 'Plastic plates', 'Plastic utensils',
        'Sando bags', 'Plastic food bags', 'Condiment sachets', 'Plastic cling wraps',
    ];

    /** @param array<int, array{item_name:string, included:bool|string, auto_calculated:bool|string, item_count:int|string}> $items */
    public function syncForActivity(Activity $activity, array $items): void
    {
        DB::transaction(function () use ($activity, $items): void {
            $rates = PlasticItemRate::query()->whereIn('item_name', self::ITEMS)->get()->keyBy('item_name');
            $existing = PlasticItemMeasurement::query()
                ->where('activity_id', $activity->id)
                ->where('source', 'Estimated')
                ->get()
                ->keyBy('item_name');

            foreach ($items as $item) {
                $rate = $rates->get($item['item_name']);
                $measurement = $existing->get($item['item_name']);
                $included = filter_var($item['included'], FILTER_VALIDATE_BOOLEAN);
                $autoCalculated = filter_var($item['auto_calculated'], FILTER_VALIDATE_BOOLEAN);
                $itemCount = $included ? (int) $item['item_count'] : 0;
                $gramsPerItem = $measurement?->grams_per_item;

                // Capture the current rate when the activity is first completed. Existing
                // snapshots remain fixed when a completed activity or global rate changes.
                if ($gramsPerItem === null && $activity->status === 'Completed') {
                    $gramsPerItem = (float) ($rate?->grams_per_item ?? 0);
                }

                $calculationRate = $gramsPerItem ?? (float) ($rate?->grams_per_item ?? 0);
                $attributes = [
                    'campus' => $activity->campus,
                    'item_count' => $itemCount,
                    'included' => $included,
                    'auto_calculated' => $autoCalculated,
                    'grams_per_item' => $gramsPerItem,
                    'weight_grams' => round($itemCount * $calculationRate, 3),
                    'measured_on' => $activity->activity_date,
                    'source' => 'Estimated',
                ];

                if ($measurement) {
                    $measurement->update($attributes);
                } else {
                    PlasticItemMeasurement::query()->create([
                        ...$attributes,
                        'activity_id' => $activity->id,
                        'item_name' => $item['item_name'],
                    ]);
                }
            }
        });
    }
}
