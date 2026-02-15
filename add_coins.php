<?php
use App\Models\User;

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

$user = User::where('identity', 'dev_mode_user')->first();
if ($user) {
    $user->coin_wallet += 10000;
    $user->save();
    echo "Added 10000 coins to user {$user->fullname}. New balance: {$user->coin_wallet}\n";
} else {
    // Fallback: try to find the last user created if dev user is not found
    $user = User::latest()->first();
    if ($user) {
        $user->coin_wallet += 10000;
        $user->save();
        echo "Added 10000 coins to user {$user->fullname} (ID: {$user->id}). New balance: {$user->coin_wallet}\n";
    } else {
        echo "No user found to add coins.\n";
    }
}
