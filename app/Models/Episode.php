<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Episode extends Model
{
    use HasFactory;
    public $table = "episodes";

    protected $fillable = [
        'drama_id',
        'episode_number',
        'content',
        'coins',
        'thumbnail',
    ];

    public function drama()
    {
        return $this->hasOne(Drama::class, 'id', 'drama_id');
    }

    

}
