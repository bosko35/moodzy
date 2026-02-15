<?php
use App\Models\Episode;
use App\Models\GlobalFunction;

require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

echo "Item Base URL: " . GlobalFunction::getItemBaseUrl() . "\n";

$episode = Episode::first();
if ($episode) {
    echo "Episode Content (Raw): " . $episode->content . "\n";
    echo "Episode Thumbnail (Raw): " . $episode->thumbnail . "\n";
} else {
    echo "No Episode found.\n";
}
