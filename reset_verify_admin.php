<?php
use App\Models\Admin;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Hash;

// Fetch admin
$admin = Admin::where('username', 'admin')->first();

if (!$admin) {
    echo "❌ Admin user not found! Creating one...\n";
    $admin = new Admin();
    $admin->username = 'admin';
    $admin->user_type = 1;
} else {
    echo "✅ Admin user found.\n";
}

// Reset password
try {
    $newPassword = 'admin';
    $encrypted = Crypt::encrypt($newPassword);
    $admin->password = $encrypted;
    $admin->save();
    
    echo "✅ Password reset to 'admin' successfully.\n";
    
    // Verify immediate decryption
    $decrypted = Crypt::decrypt($admin->password);
    echo "🔍 Verification: Decrypted password is '$decrypted'\n";
    
    if ($decrypted === $newPassword) {
        echo "✅ SUCCESS: Login should work now.\n";
    } else {
        echo "❌ ERROR: Decryption mismatch!\n";
    }
} catch (\Exception $e) {
    echo "❌ ERROR: " . $e->getMessage() . "\n";
}
