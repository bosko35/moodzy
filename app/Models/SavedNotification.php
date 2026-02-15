<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class SavedNotification extends Model
{
    use HasFactory;
    public $table = "saved_notifications";
    
    protected $fillable = [
        'my_user_id',
        'user_id',
        'item_id',
        'message',
        'type',
    ];
}
