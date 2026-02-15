<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Report extends Model
{
    use HasFactory;
    public $table = "reports";

    protected $fillable = [
        'episode_id',
        'reason',
        'description',
        'email',
        'user_id',
    ];

    public function episode()
    {
        return $this->hasOne(Episode::class, 'id', 'episode_id');
    }
}
