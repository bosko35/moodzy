<?php
use App\Models\Drama;

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

$drama = Drama::first();
if ($drama) {
    echo "DRAMA_DUMP: " . json_encode($drama->toArray()) . "\n";
} else {
    echo "NO_DRAMA_FOUND\n";
}
