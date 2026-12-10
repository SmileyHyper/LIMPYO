<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class GadParticipationRecord extends Model
{
    protected $fillable = ['campus', 'activity_name', 'activity_date', 'women_count', 'men_count'];

    protected function casts(): array
    {
        return [
            'activity_date' => 'date:Y-m-d',
            'women_count' => 'integer',
            'men_count' => 'integer',
        ];
    }
}
