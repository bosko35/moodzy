<?php
use App\Models\Drama;

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

$drama = Drama::find(1);
if ($drama) {
    $drama->is_active = 1;
    $drama->is_featured = 1;
    $drama->save();
    echo "Drama activated and featured successfully.\n";
} else {
    echo "Drama not found.\n";
}
