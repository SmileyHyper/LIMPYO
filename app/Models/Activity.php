<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Activity extends Model
{
    protected $fillable = ['name', 'campus', 'activity_date', 'participants', 'women_count', 'men_count', 'status'];

    protected $casts = [
        'women_count' => 'integer',
        'men_count' => 'integer',
    ];

    public function plasticMeasurements(): HasMany
    {
        return $this->hasMany(PlasticItemMeasurement::class);
    }

    public function getParticipantsAttribute($value): ?int
    {
        if (($this->attributes['women_count'] ?? null) !== null && ($this->attributes['men_count'] ?? null) !== null) {
            return (int) $this->attributes['women_count'] + (int) $this->attributes['men_count'];
        }

        return $value === null ? null : (int) $value;
    }
}
