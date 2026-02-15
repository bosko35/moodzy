<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Admin;
use Illuminate\Support\Facades\Crypt;

class AdminSeeder extends Seeder
{
    public function run()
    {
        Admin::create([
            'username' => 'admin',
            'password' => Crypt::encrypt('admin'),
            'user_type' => 1
        ]);
        $this->command->info('Admin user created successfully!');
    }
}
