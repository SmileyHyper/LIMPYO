<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ComplianceAssessment extends Model
{
    protected $fillable = [
        'campus',
        'compliance_rate',
        'status_note',
    ];
}
