<?php
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Config;

echo "--- S3 Connection Test ---\n";
echo "Bucket: " . env('AWS_BUCKET') . "\n";
echo "Region: " . env('AWS_DEFAULT_REGION') . "\n";

try {
    $filename = 's3_connection_test.txt';
    $content = 'Connection verified from EC2 to S3 at ' . date('Y-m-d H:i:s');
    
    echo "Attempting to upload $filename...\n";
    $result = Storage::disk('s3')->put($filename, $content, 'public');
    
    if ($result) {
        echo "SUCCESS: File '$filename' uploaded successfully.\n";
        $url = Storage::disk('s3')->url($filename);
        echo "Public URL: $url\n";
        
        // Optional: List files to confirm
        $files = Storage::disk('s3')->files();
        echo "Files in bucket root (first 5): " . implode(', ', array_slice($files, 0, 5)) . "\n";
    } else {
        echo "FAILURE: Upload returned false. Check configuration.\n";
    }
} catch (\Exception $e) {
    echo "ERROR: Exception occurred:\n";
    echo $e->getMessage() . "\n";
}
