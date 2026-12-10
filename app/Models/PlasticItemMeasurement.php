<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PlasticItemMeasurement extends Model
{
    protected $fillable = ['item_name', 'campus', 'item_count', 'included', 'auto_calculated', 'grams_per_item', 'weight_grams', 'measured_on', 'source', 'activity_id'];

    protected $casts = [
        'measured_on' => 'date:Y-m-d',
        'weight_grams' => 'decimal:3',
        'grams_per_item' => 'decimal:3',
        'included' => 'boolean',
        'auto_calculated' => 'boolean',
    ];

    public function activity(): BelongsTo
    {
        return $this->belongsTo(Activity::class);
    }
}
