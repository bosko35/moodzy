<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class CoinPack extends Model
{
    use HasFactory;
    public $table = "coin_packs";

    protected $fillable = [
        'coins',
        'bonus_coins',
        'price',
        'playstore_product_id',
        'appstore_product_id',
    ];
}
