<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Drama extends Model
{
    use HasFactory;
    public $table = "dramas";

    protected $fillable = [
        'title',
        'description',
        'category_ids',
        'thumbnail',
        'is_featured',
        'is_active',
    ];

    public function categories()
    {
        return $this->hasMany(Category::class, 'id', 'category_ids');
    }

    public function episodes()
    {
        return $this->hasMany(Episode::class, 'drama_id', 'id');
    }


}
