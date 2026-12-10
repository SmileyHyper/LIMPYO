<?php

namespace App\Http\Controllers;

use App\Models\PlasticItemMeasurement;
use App\Models\PlasticItemRate;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Inertia\Inertia;

class PlasticItemMeasurementController extends Controller
{
    private const ITEMS = [
        'Plastic water bottles', 'Plastic cups', 'Plastic straws', 'Plastic stirrers',
        'Bread wrappers', 'Snack wrappers', 'Coffee sachets', 'Plastic lids',
        'Styrofoam boxes', 'Plastic food containers', 'Plastic plates', 'Plastic utensils',
        'Sando bags', 'Plastic food bags', 'Condiment sachets', 'Plastic cling wraps',
    ];

    public function index()
    {
        $rates = PlasticItemRate::query()->whereIn('item_name', self::ITEMS)->get()->keyBy('item_name');

        return Inertia::render('Tracking', [
            'measurements' => PlasticItemMeasurement::query()
                ->with('activity:id,name')
                ->where('source', 'Estimated')
                ->where('included', true)
                ->where('item_count', '>', 0)
                ->whereHas('activity', fn ($query) => $query->where('status', 'Completed'))
                ->latest('measured_on')->latest('id')->get(),
            'plasticRates' => collect(self::ITEMS)->map(function (string $item) use ($rates): array {
                $rate = $rates->get($item);

                return ['item_name' => $item, 'grams_per_item' => $rate?->grams_per_item ?? '0.000', 'items_per_participant' => $rate?->items_per_participant ?? 0];
            })->values(),
            'campuses' => ['Main Campus', 'Tomas Oppus', 'Bontoc', 'San Juan', 'Hinunangan', 'Maasin City'],
        ]);
    }

    public function storeRates(Request $request): RedirectResponse
    {
        $validated = $request->validate([
            'rates' => ['required', 'array', 'size:'.count(self::ITEMS)],
            'rates.*.item_name' => ['required', 'string', 'in:'.implode(',', self::ITEMS), 'distinct'],
            'rates.*.grams_per_item' => ['required', 'numeric', 'min:0', 'max:999999999'],
            'rates.*.items_per_participant' => ['required', 'integer', 'min:0', 'max:1000000'],
        ]);

        DB::transaction(function () use ($validated): void {
            foreach ($validated['rates'] as $rate) {
                PlasticItemRate::query()->updateOrCreate(
                    ['item_name' => $rate['item_name']],
                    ['grams_per_item' => $rate['grams_per_item'], 'items_per_participant' => $rate['items_per_participant']],
                );
            }
        });

        return redirect()->back()->with('success', 'Plastic weight settings saved. Completed activity estimates keep the rates recorded when they were completed.');
    }
}
