<?php

namespace Database\Seeders;

use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

/**
 * LIMPYŌ demo data seeder.
 *
 * Run:  php artisan db:seed --class=DemoSeeder --no-interaction
 *
 * - Additive and idempotent: rows are matched on stable keys (updateOrInsert),
 *   nothing is deleted, and re-running will not create duplicates.
 * - Deterministic: a fixed random seed gives the same data every run.
 * - Uses DB::table() so it does not depend on model names or $fillable.
 * - Dates are relative to ANCHOR (the presentation day), so charts show a
 *   trend ending "today", with a few In review and Scheduled activities.
 */
class DemoSeeder extends Seeder
{
    private const ANCHOR = '2026-12-14';

    private const CAMPUSES = [
        'Main Campus'   => 220,
        'Tomas Oppus'   => 140,
        'Bontoc'        => 120,
        'San Juan'      => 100,
        'Hinunangan'    => 90,
        'Maasin City'   => 180,
    ];

    private const ACTIVITY_NAMES = [
        'Coastal Clean-up Drive',
        'Zero-Waste Orientation',
        'Eco-Bag Distribution',
        'Tree Planting Day',
        'Foundation Week Bazaar',
        'Intramurals Opening Program',
        'Nutrition Month Fair',
        'Research Congress',
        'Environment Month Forum',
        'Recycling Workshop',
        'Buwan ng Wika Celebration',
        'Student Leadership Summit',
        'Alumni Homecoming',
        'Campus Sports Fest',
    ];

    private const GAD_NAMES = [
        'Gender Sensitivity Training',
        "Women's Month Celebration",
        'GAD Orientation for Freshmen',
        'Anti-VAWC Seminar',
        'Gender and Development Forum',
        'Safe Spaces Act Orientation',
        'Men as Partners Forum',
    ];

    public function run(): void
    {
        mt_srand(20261214);

        $rates = DB::table('plastic_item_rates')->get();
        if ($rates->isEmpty()) {
            throw new \RuntimeException(
                'plastic_item_rates is empty. Run "php artisan migrate" first so the default rates are inserted.'
            );
        }

        DB::transaction(function () use ($rates) {
            $userIds = $this->seedUsers();
            $this->seedActivitiesAndMeasurements($rates);
            $this->seedCompliance();
            $this->seedGad();
            $this->seedWeightRecords($rates, $userIds);
        });

        $this->command?->info('LIMPYŌ demo data seeded.');
        $this->command?->line('  Admin: admin@limpyo.test / LimpyoDemo2026!');
        $this->command?->line('  Staff: staff@limpyo.test / LimpyoDemo2026!');
    }

    private function day(int $offset): string
    {
        return Carbon::parse(self::ANCHOR)->addDays($offset)->toDateString();
    }

    private function seedUsers(): array
    {
        $now = now();
        $accounts = [
            ['Demo Administrator', 'admin@limpyo.test', true],
            ['Demo Staff', 'staff@limpyo.test', false],
            ['Maria Santos', 'maria.santos@limpyo.test', false],
            ['Juan Dela Cruz', 'juan.delacruz@limpyo.test', false],
        ];

        $ids = [];
        foreach ($accounts as [$name, $email, $isAdmin]) {
            DB::table('users')->updateOrInsert(
                ['email' => $email],
                [
                    'name' => $name,
                    'password' => Hash::make('LimpyoDemo2026!'),
                    'email_verified_at' => $now,
                    'is_admin' => $isAdmin,
                    'created_at' => $now,
                    'updated_at' => $now,
                ]
            );
            $ids[] = DB::table('users')->where('email', $email)->value('id');
        }

        return $ids;
    }

    private function seedActivitiesAndMeasurements($rates): void
    {
        $campusIndex = 0;
        $namesCount = count(self::ACTIVITY_NAMES);

        foreach (self::CAMPUSES as $campus => $baseSize) {
            for ($i = 0; $i < 10; $i++) {
                $offset = -230 + ($i * 28) + ($campusIndex * 3) + mt_rand(-5, 5);
                $date = $this->day($offset);
                $name = self::ACTIVITY_NAMES[($i + $campusIndex * 2) % $namesCount];

                if ($offset > 0) {
                    $status = 'Scheduled';
                } elseif ($offset >= -21) {
                    $status = 'In review';
                } else {
                    $status = 'Completed';
                }

                $total = (int) round($baseSize * mt_rand(60, 140) / 100);
                $sexNotRecorded = $status === 'Completed' && ($i + $campusIndex) % 11 === 5;

                if ($sexNotRecorded) {
                    $women = null;
                    $men = null;
                    $participants = $total;
                } else {
                    $women = (int) round($total * mt_rand(52, 68) / 100);
                    $men = $total - $women;
                    $participants = null; // model computes women + men
                }

                $stamp = Carbon::parse($date)->min(now());

                DB::table('activities')->updateOrInsert(
                    ['name' => $name, 'campus' => $campus, 'activity_date' => $date],
                    [
                        'participants' => $participants,
                        'women_count' => $women,
                        'men_count' => $men,
                        'status' => $status,
                        'created_at' => $stamp,
                        'updated_at' => $stamp,
                    ]
                );

                $activityId = DB::table('activities')
                    ->where('name', $name)
                    ->where('campus', $campus)
                    ->where('activity_date', $date)
                    ->value('id');

                $this->seedMeasurements($activityId, $campus, $date, $status, $total, $rates, $stamp);
            }
            $campusIndex++;
        }
    }

    private function seedMeasurements(int $activityId, string $campus, string $date, string $status, int $total, $rates, $stamp): void
    {
        foreach ($rates as $rate) {
            $grams = (float) $rate->grams_per_item;
            $perParticipant = (int) $rate->items_per_participant;

            if ($perParticipant > 0) {
                $count = (int) round($total * $perParticipant * mt_rand(35, 105) / 100);
            } else {
                $count = mt_rand(1, 10) <= 4 ? 0 : mt_rand(2, max(5, intdiv($total, 6)));
            }

            DB::table('plastic_item_measurements')->updateOrInsert(
                ['activity_id' => $activityId, 'item_name' => $rate->item_name],
                [
                    'campus' => $campus,
                    'item_count' => $count,
                    'included' => $count > 0,
                    'auto_calculated' => true,
                    // Rate is snapshotted only once an activity is Completed.
                    'grams_per_item' => $status === 'Completed' ? $grams : null,
                    'weight_grams' => round($count * $grams, 3),
                    'measured_on' => $date,
                    'source' => 'Estimated',
                    'created_at' => $stamp,
                    'updated_at' => $stamp,
                ]
            );
        }
    }

    private function seedCompliance(): void
    {
        $startRates = [
            'Main Campus' => 88, 'Tomas Oppus' => 84, 'Bontoc' => 81,
            'San Juan' => 85, 'Hinunangan' => 79, 'Maasin City' => 86,
        ];
        $checkpoints = [-120, -90, -60, -30, -3];

        foreach ($startRates as $campus => $start) {
            $rate = $start;
            foreach ($checkpoints as $step => $offset) {
                $rate = min(99, $rate + mt_rand(1, 4));
                $note = $rate >= 95
                    ? 'Fully compliant: reusable containers and waste segregation in place'
                    : ($rate >= 88
                        ? 'Mostly compliant: minor lapses among canteen vendors'
                        : 'Needs improvement: single-use items still sold in the canteen');
                $stamp = Carbon::parse(self::ANCHOR)->addDays($offset)->setTime(9, 0);

                DB::table('compliance_assessments')->updateOrInsert(
                    ['campus' => $campus, 'created_at' => $stamp],
                    [
                        'compliance_rate' => $rate,
                        'status_note' => $note,
                        'updated_at' => $stamp,
                    ]
                );
            }
        }
    }

    private function seedGad(): void
    {
        $campusIndex = 0;
        foreach (array_keys(self::CAMPUSES) as $campus) {
            foreach (self::GAD_NAMES as $i => $name) {
                $date = $this->day(-290 + ($i * 40) + ($campusIndex * 4) + mt_rand(-4, 4));
                $stamp = Carbon::parse($date);

                DB::table('gad_participation_records')->updateOrInsert(
                    ['campus' => $campus, 'activity_name' => $name, 'activity_date' => $date],
                    [
                        'women_count' => mt_rand(25, 95),
                        'men_count' => mt_rand(15, 70),
                        'created_at' => $stamp,
                        'updated_at' => $stamp,
                    ]
                );
            }
            $campusIndex++;
        }
    }

    private function seedWeightRecords($rates, array $userIds): void
    {
        $names = $rates->pluck('item_name')->values();

        for ($i = 0; $i < 60; $i++) {
            $name = $names[mt_rand(0, $names->count() - 1)];
            $userId = $userIds[mt_rand(0, count($userIds) - 1)];
            $stamp = Carbon::parse(self::ANCHOR)
                ->subDays(mt_rand(0, 230))
                ->setTime(mt_rand(8, 17), mt_rand(0, 59));

            DB::table('plastic_weight_records')->updateOrInsert(
                ['plastic_name' => $name, 'user_id' => $userId, 'created_at' => $stamp],
                [
                    'weight_grams' => mt_rand(500, 250000) / 100,
                    'updated_at' => $stamp,
                ]
            );
        }
    }
}
