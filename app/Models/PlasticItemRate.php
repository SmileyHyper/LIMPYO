<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PlasticItemRate extends Model
{
    protected $fillable = ['item_name', 'grams_per_item', 'items_per_participant'];

    protected $casts = [
        'grams_per_item' => 'decimal:3',
        'items_per_participant' => 'integer',
    ];
}
