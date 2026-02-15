<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use App\Models\Category;
use App\Models\CoinPack;
use App\Models\Drama;
use App\Models\Episode;
use App\Models\GlobalFunction;
use App\Models\GlobalSettings;
use App\Models\Language;
use App\Models\Notification;
use App\Models\OnboardingScreen;
use App\Models\Report;
use App\Models\ReportReason;
use App\Models\Trending;
use App\Models\User;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\File;

class SettingsController extends Controller
{
    public function index()
    {
        $counts = [
            'users' => User::count(),
            'drama' => Drama::count(),
            'reports' => Report::count(),
            'episodes' => Episode::count(),
            'trending' => Trending::count(),
            'notifications' => Notification::count(),
            'coinPacks' => CoinPack::count(),
            'categories' => Category::count(),
        ];

        $setting = GlobalSettings::first();

        try {
            $filePath = base_path('googleCredentials.json');
            if (!File::exists($filePath)) {
                return GlobalFunction::sendSimpleResponse(404, 'The googleCredentials.json file does not exist.');
            }

            $contents = File::get($filePath);
            if (empty(trim($contents))) {
                return response()->view('google_credentials_empty');
            }

            $json = json_decode($contents, true);
            if (json_last_error() !== JSON_ERROR_NONE) {
                return GlobalFunction::sendSimpleResponse(400, 'The googleCredentials.json file contains invalid JSON.');
            }
        } catch (\Exception $e) {
            return GlobalFunction::sendSimpleResponse(500, 'An error occurred: ' . $e->getMessage());
        }

        return view('index', [
            'counts' => $counts,
            'setting' => $setting,
        ]);
    }

    public function settings()
    {
        $setting = GlobalSettings::first();

        $packageName = '';
        $sha256 = '';
        $iosAppId = '';
        $iosPackageName = '';
        $iosTeamId = '';

        $assetFilePath = public_path('assets/assetlinks.json');
        if (File::exists($assetFilePath)) {
            $jsonContent = File::get($assetFilePath);
            $data = json_decode($jsonContent, true);

            if (!empty($data) && isset($data[0]['target'])) {
                $packageName = $data[0]['target']['package_name'] ?? '';
                $sha256 = isset($data[0]['target']['sha256_cert_fingerprints'])
                    ? implode(',', $data[0]['target']['sha256_cert_fingerprints'])
                    : '';
            }
        }

        $aasaFilePath = public_path('assets/apple-app-site-association');
        if (File::exists($aasaFilePath)) {
            $jsonContent = File::get($aasaFilePath);
            $data = json_decode($jsonContent, true);

            if (!empty($data) && isset($data['applinks']['details'][0]['appIDs'][0])) {
                $appId = $data['applinks']['details'][0]['appIDs'][0];
                $iosAppId = $appId;

                $parts = explode('.', $appId, 2);
                if (count($parts) === 2) {
                    $iosTeamId = $parts[0];
                    $iosPackageName = $parts[1];
                }
            }
        }

        return view('settings', compact(
            'setting',
            'packageName',
            'sha256',
            'iosAppId',
            'iosPackageName',
            'iosTeamId'
        ));
    }

    public function fetchSettings()
    {
        $data = GlobalSettings::first();
        $data->itemBaseUrl = GlobalFunction::getItemBaseUrl();
        $languages = Language::where('status', 1)->get();
        $categories = Category::get();
        $onBoardings = OnboardingScreen::orderBy('position')->get();
        $reportReasons = ReportReason::get();
        $coinPacks = CoinPack::get();

        $data->languages = $languages;
        $data->onBoardings = $onBoardings;
        $data->categories = $categories;
        $data->reportReasons = $reportReasons;
        $data->coinPacks = $coinPacks;

        return GlobalFunction::sendDataResponse(true, 'Fetch Settings', $data);
    }

    public function saveSettings(Request $request)
    {
        $setting = GlobalSettings::first();

        if (!$setting) {
            return GlobalFunction::sendSimpleResponse(false, 'Setting Not Found.');
        }
        if ($request->has('app_name')) {
            $setting->app_name = $request->app_name;
            $request->session()->put('app_name', $setting['app_name']);
        }
        if ($request->has('watch_ad_to_get_coins')) {
            $setting->watch_ad_to_get_coins = $request->watch_ad_to_get_coins;
        }
        if ($request->has('support_email')) {
            $setting->support_email = $request->support_email;
        }
        if ($request->hasFile('favicon')) {
            $file = $request->file('favicon');
            GlobalFunction::saveFileInLocal($file, 'favicon.png');
        }
        if ($request->hasFile('logo_dark')) {
            $file = $request->file('logo_dark');
            GlobalFunction::saveFileInLocal($file, 'logo-dark.png');
        }
        if ($request->hasFile('logo_light')) {
            $file = $request->file('logo_light');
            GlobalFunction::saveFileInLocal($file, 'logo.png');
        }
        if ($request->hasFile('appOverviewImage')) {
            $file = $request->file('appOverviewImage');
            GlobalFunction::saveFileInLocal($file, 'download-app-ss.png');
        }
        if ($request->has('app_store_download_link')) {
            $setting->app_store_download_link = $request->app_store_download_link;
        }
        if ($request->has('play_store_download_link')) {
            $setting->play_store_download_link = $request->play_store_download_link;
        }
        if ($request->hasFile('login_bg_image')) {
            $file = $request->file('login_bg_image');
            GlobalFunction::saveFileInLocal($file, 'login_bg_image.png');
        }
        if ($request->has('subscription_view_frequency')) {
            $setting->subscription_view_frequency = $request->subscription_view_frequency;
        }
        if ($request->has('uri_scheme')) {
            $setting->uri_scheme = $request->uri_scheme;
        }
        if ($request->has('watch_ad_per_day')) {
            $setting->watch_ad_per_day = $request->watch_ad_per_day;
        }
        $setting->save();

        return GlobalFunction::sendSimpleResponse(true, 'Setting Updated Successfully.');
    }

    public function androidDeepLinking(Request $request)
    {
        $request->validate([
            'sha_256' => 'required|array',
            'sha_256.*' => 'string', // each element must be a string
            'package_name' => 'required|string',
        ]);

        $filePath = public_path('assets/assetlinks.json');

        // Convert all values to uppercase
        $shaArray = array_map(function ($val) {
            return strtoupper(trim($val));
        }, $request->sha_256);

        // Build new JSON structure (overwrite everything)
        $data = [
            [
                "relation" => ["delegate_permission/common.handle_all_urls"],
                "target" => [
                    "namespace" => "android_app",
                    "package_name" => $request->package_name,
                    "sha256_cert_fingerprints" => $shaArray,
                ]
            ]
        ];

        // Save file (pretty JSON)
        File::put($filePath, json_encode($data, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES));

        return response()->json([
            'status' => true,
            'message' => 'assetlinks.json file replaced successfully',
            'data' => $data,
        ]);
    }

    public function iOSDeepLinking(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'team_id' => 'required|string',
            'package_name' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'status' => false,
                'message' => $validator->errors()->first(),
            ]);
        }

        $teamId = strtoupper(trim($request->team_id)); // Ensure uppercase
        $packageName = trim($request->package_name);

        // Build AppID
        $appId = $teamId . '.' . $packageName;

        // Construct AASA structure
        $aasaData = [
            "applinks" => [
                "apps" => [],
                "details" => [
                    [
                        "appIDs" => [$appId],
                        "components" => [
                            [
                                "/" => "*",
                                "?" => ["\$web_only" => "true"],
                                "exclude" => true,
                                "comment" => "Exclude web_only links"
                            ],
                            [
                                "/" => "*",
                                "?" => ["%24web_only" => "true"],
                                "exclude" => true,
                                "comment" => "Exclude encoded web_only links"
                            ],
                            [
                                "/" => "/e/*",
                                "exclude" => true,
                                "comment" => "Exclude /e/* paths"
                            ],
                            [
                                "/" => "*",
                                "comment" => "Allow all other paths"
                            ],
                            [
                                "/" => "/",
                                "comment" => "Allow root path"
                            ]
                        ]
                    ]
                ]
            ],
            "webcredentials" => [
                "apps" => [$appId]
            ]
        ];

        // Save to root public folder (no extension for iOS)
        $filePath = public_path('assets/apple-app-site-association');
        File::put($filePath, json_encode($aasaData, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES));

        return response()->json([
            'status' => true,
            'message' => 'iOS Deep Linking settings saved successfully.',
        ]);
    }

    public function changePassword(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'password' => 'required|string',
            'new_password' => 'required|string', // requires new_password_confirmation
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $admin = Admin::where('user_type', 1)->first();
        if (!$admin) {
            return GlobalFunction::sendSimpleResponse(false, 'Admin not found.');
        }

        try {
            $decryptedPassword = Crypt::decrypt($admin->password);

            if ($request->password !== $decryptedPassword) {
                return GlobalFunction::sendSimpleResponse(false, 'Old password does not match.');
            }

            // Encrypt and save new password
            $admin->password = Crypt::encrypt($request->new_password);
            $admin->save();

            return GlobalFunction::sendSimpleResponse(true, 'Password changed successfully.');
        } catch (\Exception $e) {
            return GlobalFunction::sendSimpleResponse(false, 'Password decryption failed.');
        }
    }

    public function admobSettingSave(Request $request)
    {
        $admobSetting = GlobalSettings::first();
        if (!$admobSetting) {
            return GlobalFunction::sendSimpleResponse(false, 'Admob Not Found');
        }

        $admobSetting->banner_id_android = $request->banner_id_android;
        $admobSetting->interstitial_id_android = $request->interstitial_id_android;
        $admobSetting->rewarded_id_android = $request->rewarded_id_android;
        $admobSetting->banner_id_ios = $request->banner_id_ios;
        $admobSetting->interstitial_id_ios = $request->interstitial_id_ios;
        $admobSetting->rewarded_id_ios = $request->rewarded_id_ios;

        $admobSetting->save();

        return GlobalFunction::sendSimpleResponse(true, 'Admob Updated Successfully.');
    }

    public function updatePrivacyAndTerms(Request $request)
    {
        $setting = GlobalSettings::first();

        if ($request->has('privacy_policy')) {
            $setting->privacy_policy = $request->privacy_policy;
        }

        if ($request->has('terms_of_use')) {
            $setting->terms_of_use = $request->terms_of_use;
        }

        $setting->save();

        return GlobalFunction::sendSimpleResponse(true, 'Update Successfully.');
    }

    public function privacy_policy()
    {
        $setting = GlobalSettings::first();

        return view('privacy_policy', [
            'data' => $setting->privacy_policy
        ]);
    }

    public function terms_of_use()
    {
        $setting = GlobalSettings::first();

        return view('terms_of_use', [
            'data' => $setting->terms_of_use
        ]);
    }

    public function imageUploadInEditor(Request $request)
    {
        if ($request->hasFile('image')) {
            $image = $request->file('image');
            $path = $image->store('editor', 'public'); // Save image in 'public/storage/images'
            return response()->json(['imagePath' => $path]);
        }
        return response()->json(['error' => 'No image uploaded'], 400);
    }

    public function reportReasonList(Request $request)
    {
        $query = ReportReason::query();
        $totalData = $query->count();

        $columns = 'id';
        $orderDir = 'desc';
        $limit = $request->input('length');
        $start = $request->input('start');
        $orderColumn = $columns;
        $searchValue = $request->input('search.value');

        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->where('title', 'LIKE', "%{$searchValue}%");
            });
        }

        $totalFiltered = $query->count();

        $result = $query->orderBy($orderColumn, $orderDir)
            ->offset($start)
            ->limit($limit)
            ->get();

        $data = $result->map(function ($item) {
            $edit = '<a href="#"
                        rel="' . $item->id . '"
                        data-title="' . $item->title . '"
                        class="action-btn edit d-flex align-items-center justify-content-center btn border rounded-2 text-success">
                        <i class="uil-pen"></i>
                        </a>';

            $delete = "<a href='#'
                      rel='{$item->id}'
                      class='action-btn delete d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                        <i class='uil-trash-alt'></i>
                    </a>";

            $action = "<span class='d-flex justify-content-start align-items-center'>{$edit}{$delete}</span>";

            return [
                $item->title,
                $action
            ];
        });

        $json_data = [
            "draw" => intval($request->input('draw')),
            "recordsTotal" => intval($totalData),
            "recordsFiltered" => intval($totalFiltered),
            "data" => $data,
        ];

        return response()->json($json_data);
    }

    public function addReportReason(Request $request)
    {
        $reportReason = ReportReason::create([
            'title' => $request->title,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Report Reason Added Successfully.', $reportReason);
    }

    public function updateReportReason(Request $request)
    {
        $reportReason = ReportReason::find($request->report_reason_id);
        $reportReason->title = $request->title;
        $reportReason->save();

        return GlobalFunction::sendDataResponse(true, 'Report Reason Updated Successfully.', $reportReason);
    }

    public function deleteReportReason(Request $request)
    {
        $reportReason = ReportReason::find($request->report_reason_id);
        $reportReason->delete();

        return GlobalFunction::sendSimpleResponse(true, 'Report Reason Deleted Successfully.');
    }

    public function onboardingList(Request $request)
    {
        $query = OnboardingScreen::orderBy('position');
        $totalData = $query->count();

        $columns = 'id';
        $orderDir = 'desc';
        $limit = $request->input('length');
        $start = $request->input('start');
        $orderColumn = $columns;
        $searchValue = $request->input('search.value');

        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->where('title', 'LIKE', "%{$searchValue}%")
                    ->orWhere('description', 'LIKE', "%{$searchValue}%");
            });
        }

        $totalFiltered = $query->count();

        $result = $query->orderBy($orderColumn, $orderDir)
            ->offset($start)
            ->limit($limit)
            ->get();

        $itemBaseUrl = GlobalFunction::getItemBaseUrl();

        $data = $result->map(function ($item) use ($itemBaseUrl) {

            $sortable = "<div data-id='{$item->id}' class='sort-handler grabbable action-btn d-flex align-items-center justify-content-center border rounded-2 text-info'>
                <i class='uil-direction'></i>
            </div>";

            $onboardingImageUrl = $item->image
                ? $itemBaseUrl . $item->image
                : asset('assets/img/placeholder.png');

            $image = "<img src='{$onboardingImageUrl}' class='rounded me-1 object-fit-cover bg-info-lighten border' data-fancybox height='80' width='80' />
                    <div class='text-body m-0 d-inline-block align-middle font-16'>
                        <span class='text-dark mt-0'>{$item->title}</span>
                        <p class='mb-0 fs-5'>{$item->description}</p>
                    </div>";

            $edit = "<a href='#'
                        rel='{$item->id}'
                        data-title='{$item->title}'
                        data-description='{$item->description}'
                        class='action-btn edit d-flex align-items-center justify-content-center btn border rounded-2 text-success'>
                        <i class='uil-pen'></i>
                        </a>";

            $delete = "<a href='#'
                      rel='{$item->id}'
                      class='action-btn delete d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                        <i class='uil-trash-alt'></i>
                    </a>";

            $action = "<span class='d-flex justify-content-end align-items-center'>{$edit}{$delete}</span>";

            return [
                $sortable,
                $item->position,
                $image,
                $action
            ];
        });

        $json_data = [
            "draw" => intval($request->input('draw')),
            "recordsTotal" => intval($totalData),
            "recordsFiltered" => intval($totalFiltered),
            "data" => $data,
        ];

        return response()->json($json_data);
    }

    public function addOnboarding(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'image' => 'nullable|image|mimes:jpg,jpeg,png,svg',
        ]);

        $onboardingScreenCount = OnboardingScreen::count();

        $onboardingScreen = OnboardingScreen::create([
            'title' => $request->title,
            'description' => $request->description,
            'position' => $onboardingScreenCount + 1,
            'image' => $request->hasFile('image') ? GlobalFunction::saveFileAndGivePath($request->file('image')) : null,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Onboarding Screen Added Successfully.', $onboardingScreen);
    }

    public function updateOnboardingScreen(Request $request)
    {
        $onboardingScreen = OnboardingScreen::find($request->onboarding_id);
        if ($request->has('title')) {
            $onboardingScreen->title = $request->title;
        }
        if ($request->has('description')) {
            $onboardingScreen->description = $request->description;
        }
        if ($request->hasFile('image')) {
            GlobalFunction::deleteFile($onboardingScreen->image);
            $onboardingScreen->image = GlobalFunction::saveFileAndGivePath($request->file('image'));
        }
        $onboardingScreen->save();

        return GlobalFunction::sendDataResponse(true, 'Onboarding Screen Updated Successfully.', $onboardingScreen);
    }

    public function deleteOnboardingScreen(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'onboarding_id' => 'required|exists:onboarding_screens,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $onboardingScreen = OnboardingScreen::find($request->onboarding_id);
        GlobalFunction::deleteFile($onboardingScreen->image);
        $deletedPosition = $onboardingScreen->position;
        $onboardingScreen->delete();

        OnboardingScreen::where('position', '>', $deletedPosition)
            ->orderBy('position', 'asc')
            ->decrement('position');

        return GlobalFunction::sendSimpleResponse(true, 'Onboarding Screen Deleted Successfully.');
    }

    public function updateOnboardingOrder(Request $request)
    {
        $order = $request->order;
        foreach ($order as $index => $id) {
            OnboardingScreen::where('id', $id)->update(['position' => $index + 1]);
        }
        return GlobalFunction::sendSimpleResponse(true, 'Onboarding order updated successfully.');
    }

    public function admobAndroidStatusByAdmin(Request $request)
    {
        $setting = GlobalSettings::first();
        $setting->admob_android_status = $request->status;
        $setting->save();

        return GlobalFunction::sendSimpleResponse(true, 'Admob Status changed successfully.');
    }

    public function admobIosStatusByAdmin(Request $request)
    {
        $setting = GlobalSettings::first();
        $setting->admob_ios_status = $request->status;
        $setting->save();

        return GlobalFunction::sendSimpleResponse(true, 'Admob Status changed successfully.');
    }

    public function fetchChartData(Request $request)
    {
        $month = $request->month;
        $year = $request->year;

        // Log::debug($month . $year);

        $startDate = Carbon::create($year, $month, 1);
        $endDate = Carbon::create($year, $month, 1)->endOfMonth();
        $dates = collect();

        $datesWithCount = [];
        for ($date = $startDate; $date->lte($endDate); $date->addDay()) {
            $formattedDate = $date->format('Y-m-d');
            $dates->push($formattedDate);

            $usersCount = User::whereDate('created_at', $date)->count();

            $datesWithCount[] = [
                'date' => $formattedDate,
                'usersCount' => $usersCount,
            ];
        }
        return GlobalFunction::sendDataResponse(true, 'Users fetched successfully.', $datesWithCount);
    }

    public function buyCoins(Request $request)
    {
        $rules = [
            'user_id' => 'required|exists:users,id',
            'coin_package_id' => 'required|exists:coin_packs,id',
            'purchased_at' => 'required',
        ];

        $validator = Validator::make($request->all(), $rules);
        if ($validator->fails()) {
            return response()->json(['status' => false, 'message' => $validator->errors()->first()]);
        }

        $user = User::findOrFail($request->user_id);

        $date = Carbon::now();
        $timeInMilliseconds = $date->valueOf();
        $bufferTimeInMs = 30000;

        if($timeInMilliseconds - $request->purchased_at > $bufferTimeInMs){
            return GlobalFunction::sendSimpleResponse(false, 'something went wrong!-0');
        }

        $coinPackage = CoinPack::find($request->coin_package_id);
        $userId = $request->user_id;
        $rcProjectId = env('RC_PROJECT_ID');
        $rcApiKey = env('RC_KIT_API_KEY');

         // Define the external API URL you want to call
         $apiUrl = 'https://api.revenuecat.com/v2/projects/'.$rcProjectId.'/customers/'.$userId.'/purchases?limit=10000';
        //  Log::debug($apiUrl);

         try {
             $response = Http::withHeaders([
                'Authorization' => 'Bearer ' . $rcApiKey
            ])->get($apiUrl);

             // Check if the request was successful
             if ($response->successful()) {

                // Log::debug($response->json());
                $jsonResponse = $response->json();
                $items = $jsonResponse['items'];
                // Log::debug($items);

              $matchedItem = collect($items)
                            ->filter(function ($item) {
                                return isset($item['store_purchase_identifier'], $item['purchased_at']);
                            })
                            ->sortByDesc('purchased_at')
                            ->first();


                if ($matchedItem) {

                    Log::debug($matchedItem);
                    Log::debug($matchedItem['product_id']);
                    $date = Carbon::now();
                    $timeInMilliseconds = $date->valueOf();

                    Log::debug("timeInMilliseconds" . $timeInMilliseconds);
                    Log::debug("matchedItem" . $matchedItem['purchased_at']);
                    
                    if(($timeInMilliseconds - $matchedItem['purchased_at']) > $bufferTimeInMs){
                        return GlobalFunction::sendSimpleResponse(false, 'something went wrong!-1');
                    }

                    $productVerifyUrl = 'https://api.revenuecat.com/v2/projects/'.$rcProjectId.'/products/'.$matchedItem['product_id'];
                    $productResponse = Http::withHeaders([
                        'Authorization' => 'Bearer ' . $rcApiKey
                    ])->get($productVerifyUrl);

                    
                    Log::debug($productResponse);

                    if ($productResponse->successful()) {
                        $productResponse = $productResponse->json();
                         Log::debug($productResponse);
                        
                        if($matchedItem['store'] == 'play_store'){
                            $productId = $coinPackage->playstore_product_id;
                        }else{
                            $productId = $coinPackage->appstore_product_id;
                         }

                         if($productResponse['store_identifier'] != $productId){
                            return GlobalFunction::sendSimpleResponse(false,'somehting went wrong!-2');
                         }

                        $user->coin_wallet += ($coinPackage->coins + $coinPackage->bonus_coins);
                        $user->save();

                        return GlobalFunction::sendDataResponse(true, 'coins purchased successfully', $user);

                    }else{
                         return GlobalFunction::sendSimpleResponse(false,'somehting went wrong!-3');
                    }

                } else {
                    return GlobalFunction::sendSimpleResponse(false, 'no purchased item found!');
                }

            } else {
                // Log::debug($response->body());
               return GlobalFunction::sendSimpleResponse(false, 'something went wrong!-4');
             }
         } catch (\Exception $e) {
            //  Log::debug( $e->getMessage());
             return GlobalFunction::sendSimpleResponse(false, 'something went wrong!-5');

         }

    }
}
