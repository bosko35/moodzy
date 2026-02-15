<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Trending extends Model
{
    use HasFactory;
    public $table = "trendings";

    protected $fillable = [
        'drama_id',
        'position',
    ];

    public function drama()
    {
        return $this->hasOne(Drama::class, 'id', 'drama_id');
    }
}
