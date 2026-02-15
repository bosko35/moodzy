<?php
require __DIR__.'/vendor/autoload.php';
$app = require_once __DIR__.'/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Http\Kernel::class);
$response = $kernel->handle(
    $request = Illuminate\Http\Request::capture()
);

use App\Models\Admin;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Session;

echo "--- Admin Password Reset Tool ---\n";

try {
    // Check if we can connect to DB
    echo "Checking Database Connection...\n";
    \DB::connection()->getPdo();
    echo "Database connection OK.\n";
    
    // Find Admin User
    $username = 'admin';
    $password = 'admin';
    
    echo "Searching for user: $username\n";
    $admin = Admin::where('username', $username)->first();
    
    if (!$admin) {
        echo "User '$username' not found. Creating new admin user...\n";
        $admin = new Admin();
        $admin->username = $username;
        $admin->user_type = 1; 
        // Add other fields if necessary based on schema, e.g. email, but schema seems simple from previous context
    } else {
        echo "User '$username' found (ID: " . $admin->id . "). Updating password...\n";
    }
    
    // Encrypt password using Laravel's Crypt facade (as seen in LoginController)
    $encryptedPassword = Crypt::encrypt($password);
    $admin->password = $encryptedPassword;
    $admin->save();
    
    echo "--------------------------------------------------\n";
    echo "SUCCESS: Password for user '$username' has been reset to '$password'.\n";
    echo "--------------------------------------------------\n";
    
    // Verify it can be decrypted back
    $decrypted = Crypt::decrypt($admin->password);
    if ($decrypted === $password) {
        echo "Verification: Decryption successful. Login should work.\n";
    } else {
        echo "WARNING: Decrypt check failed! Check APP_KEY consistency.\n";
    }

} catch (\Exception $e) {
    echo "ERROR: " . $e->getMessage() . "\n";
    echo $e->getTraceAsString();
}
