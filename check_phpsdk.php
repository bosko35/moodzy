<?php
require __DIR__.'/vendor/autoload.php';

echo "--- PHP Network Check ---\n";

echo "Checking Google...\n";
$google = @file_get_contents('https://www.google.com');
if ($google) echo "Google OK (" . strlen($google) . " bytes)\n";
else echo "Google FAIL\n";

echo "Checking S3 Endpoint (Direct)...\n";
$s3 = @file_get_contents('https://s3.eu-north-1.amazonaws.com');
if ($s3) echo "S3 OK (" . strlen($s3) . " bytes)\n"; // XML error expected, but connection OK
else echo "S3 FAIL\n";

echo "Checking AWS SDK Minimal Client...\n";
use Aws\S3\S3Client;
try {
    $s3Client = new S3Client([
        'version' => 'latest',
        'region'  => 'eu-north-1',
        'credentials' => false, // Anonymous, should fail with 403 quickly
        'http'    => ['connect_timeout' => 5, 'timeout' => 5]
    ]);
    
    echo "Client created. Listing buckets (expecting 403)...\n";
    $s3Client->listBuckets();
} catch (\Aws\Exception\AwsException $e) {
    echo "SDK OK (Caught expected AWS error: " . $e->getAwsErrorCode() . ")\n";
} catch (\Exception $e) {
    echo "SDK FAIL (General Error: " . $e->getMessage() . ")\n";
}
