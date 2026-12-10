<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PlasticWeightRecord extends Model
{
    protected $fillable = ['user_id', 'plastic_name', 'weight_grams'];

    protected $casts = [
        'weight_grams' => 'decimal:2',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }
}
