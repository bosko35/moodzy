<?php

namespace App\Models;

use Exception;
use Google\Client;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Storage;

class GlobalFunction extends Model
{
    use HasFactory;

    public static function notifyAllUsers($title, $description)
    {
        try {
            $client = new Client();
            $client->setAuthConfig(base_path('googleCredentials.json'));
            $client->addScope('https://www.googleapis.com/auth/firebase.messaging');
            $client->fetchAccessTokenWithAssertion();

            $accessToken = $client->getAccessToken()['access_token'] ?? null;
            if (!$accessToken) {
                throw new Exception('Failed to fetch access token.');
            }

            $credentials = json_decode(file_get_contents(base_path('googleCredentials.json')), true);
            if (empty($credentials['project_id'])) {
                throw new Exception('Project ID is missing in the credentials file.');
            }

            $url = sprintf('https://fcm.googleapis.com/v1/projects/%s/messages:send', $credentials['project_id']);

            $notificationArray = [
                'title' => $title,
                'body'  => $description,
            ];

            // iOS Notification Payload
            $iosPayload = [
                'message' => [
                    'topic' => env('NOTIFICATION_TOPIC') . '_ios',
                    'data' => $notificationArray, // Data payload
                    'notification' => $notificationArray, // For iOS foreground/background notifications
                    'apns' => [
                        'payload' => [
                            'aps' => ['sound' => 'default']
                        ]
                    ]
                ]
            ];

            // Android Notification Payload (use 'data' instead of 'notification' if required)
            $androidPayload = [
                'message' => [
                    'topic' => env('NOTIFICATION_TOPIC') . '_android',
                    'data' => $notificationArray,  // Ensure Android gets the notification
                    'android' => [
                        'priority' => 'high',
                        'notification' => [
                            'sound' => 'default',
                            'title' => $title,
                            'body' => $description,
                        ]
                    ]
                ]
            ];

            // Send iOS Notification
            $iosResponse = Http::withToken($accessToken)
                ->withHeaders(['Content-Type' => 'application/json'])
                ->post($url, $iosPayload);

            // Send Android Notification
            $androidResponse = Http::withToken($accessToken)
                ->withHeaders(['Content-Type' => 'application/json'])
                ->post($url, $androidPayload);

            if ($iosResponse->failed() || $androidResponse->failed()) {
                throw new Exception('FCM Send Error: ' . $iosResponse->body() . ' | ' . $androidResponse->body());
            }

            return response()->json([
                'status' => true,
                'message' => 'Notification sent successfully',
                'ios_response' => $iosResponse->json(),
                'android_response' => $androidResponse->json(),
            ]);
        } catch (Exception $e) {
            Log::error('Push Notification Error: ' . $e->getMessage());

            return response()->json([
                'status' => false,
                'message' => $e->getMessage()
            ], 500);
        }
    }

    public static function saveFileAndGivePath($file)
    {
        $storageType = env('FILES_STORAGE_LOCATION');

        $fileName = time()  . '_' . env('APP_NAME') . '_' . str_replace(" ", "_", $file->getClientOriginalName());
        $appName = env('APP_NAME') ? env('APP_NAME') . '/' : '';
        $filePath = ($storageType === 'PUBLIC') ? 'uploads/' . $fileName : $appName . 'uploads/' . $fileName;

        switch ($storageType) {
            case ('AWSS3'):
                Storage::disk('s3')->put($filePath, file_get_contents($file), 'public');
                break;
            case ('DOSPACE'):
                Storage::disk('digitalocean')->put($filePath, file_get_contents($file), 'public');
                break;
            case ('PUBLIC'):
                Storage::disk('public')->put($filePath, file_get_contents($file), 'public');
                break;
        }

        return $filePath;
    }

    public static function generateFileUrl($filePath)
    {
        $storageType = env('FILES_STORAGE_LOCATION');
        switch ($storageType) {
            case ('AWSS3'):
                return env('AWS_ITEM_BASE_URL') . $filePath;
            case ('DOSPACE'):
                return env('DO_SPACE_URL') . $filePath;
            case ('PUBLIC'):
                return rtrim(env('APP_URL'), '/') . '/storage/' . $filePath;
        }
    }

    public static function deleteFile($filePath)
    {
        if (empty($filePath)) {
            return;
        }
        
        $storageType = env('FILES_STORAGE_LOCATION');

        switch ($storageType) {
            case ('AWSS3'):
                // Check and delete the file from AWS S3
                if (Storage::disk('s3')->exists($filePath)) {
                    Storage::disk('s3')->delete($filePath);
                }
                break;
            case ('DOSPACE'):
                // Check and delete the file from DigitalOcean Spaces
                if (Storage::disk('digitalocean')->exists($filePath)) {
                    Storage::disk('digitalocean')->delete($filePath);
                }
                break;
            case ('PUBLIC'):
                // Check and delete the file from local storage
                if (Storage::disk('local')->exists('public/' . $filePath)) {
                    Storage::disk('local')->delete('public/' . $filePath);
                }
                break;
        }
    }

    public static function saveFileInLocal($file, $filename)
    {
        if ($file != null) {
            $filePath = public_path('assets/img/' . $filename);
            $file->move(public_path('assets/img'), $filename);
            return $filePath;
        } else {
            return null;
        }
    }

    public static function createMediaUrl($media)
    {
        $url = url('public/storage/' . $media);
        return $url;
    }

    public static function sendSimpleResponse($status, $msg)
    {
        return response()->json(['status' => $status, 'message' => $msg]);
    }

    public static function sendDataResponse($status, $msg, $data)
    {
        return response()->json(['status' => $status, 'message' => $msg, 'data' => $data]);
    }

    public static function generateRandomString($length)
    {
        $characters = 'abcdefghijklmnopqrstuvwxyz';
        $charactersLength = strlen($characters);
        $randomString = '';
        for ($i = 0; $i < $length; $i++) {
            $randomString .= $characters[rand(0, $charactersLength - 1)];
        }
        return $randomString;
    }

    public static function getItemBaseUrl()
    {
        $storageType = env('FILES_STORAGE_LOCATION');
        switch ($storageType) {
            case ('AWSS3'):
                return env('AWS_ITEM_BASE_URL');
            case ('DOSPACE'):
                return env('DO_SPACE_URL');
            case ('PUBLIC'):
                return rtrim(env('APP_URL'), '/') . '/storage/';
        }
    }

    public static function CommonUserCard($userId, $itemBaseUrl)
    {
        $user = User::find($userId);
        if (!$user) {
            return '';
        }

        $imageUrl = $user->profile_image
            ? rtrim($itemBaseUrl, '/') . '/' . ltrim($user->profile_image, '/')
            : asset('assets/img/placeholder.png');

        $userCard = "<div class='d-inline-flex align-items-center bg-light pe-3 ms-2 border rounded-pill'>
                        <img src='{$imageUrl}' class='avatar-sm me-1 rounded-circle object-fit-cover bg-primary-lighten text-info rounded border'>
                        <div class='d-inline-flex align-items-center gap-2 ms-1'>
                            <span class='text-body fw-medium'>{$user->fullname}</span>
                        </div>
                    </div>";

        return $userCard;
    }

    public static function formateDate($date)
    {
        $formateDate = $date->format('d M Y');
        return $formateDate;
    }
 
}
