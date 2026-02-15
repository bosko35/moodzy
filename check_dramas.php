<?php
use App\Models\Drama;
use App\Models\Category;
use App\Models\Constants;

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

echo "Total Dramas: " . Drama::count() . "\n";
echo "Active Dramas: " . Drama::where('is_active', 1)->count() . "\n";
echo "Featured Dramas: " . Drama::where('is_featured', 1)->count() . "\n";

$dramas = Drama::all();
foreach($dramas as $drama) {
    echo "ID: {$drama->id}, Title: {$drama->title}, Active: {$drama->is_active}, Category IDs: {$drama->category_ids}\n";
}

echo "Total Categories: " . Category::count() . "\n";
