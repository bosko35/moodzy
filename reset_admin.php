<?php
use App\Models\Admin;
use Illuminate\Support\Facades\Crypt;

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

$admin = Admin::where('username', 'admin')->first();
if ($admin) {
    $admin->password = Crypt::encrypt('admin');
    $admin->save();
    echo "PASSWORD_RESET_SUCCESS";
} else {
    echo "USER_NOT_FOUND";
}
