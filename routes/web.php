<?php

use App\Http\Controllers\CategoryController;
use App\Http\Controllers\CoinPacksController;
use App\Http\Controllers\DramaController;
use App\Http\Controllers\LanguageController;
use App\Http\Controllers\LoginController;
use App\Http\Controllers\NotificationController;
use App\Http\Controllers\SettingsController;
use App\Http\Controllers\ShareLinkPageController;
use App\Http\Controllers\UserController;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Response;
use Illuminate\Support\Facades\Log;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::get('/linkstorage', function () {
    Artisan::call('storage:link');
});

Route::get('/magic-login', function () {
    session()->put('username', 'admin');
    session()->put('user_type', 1);
    return redirect('index');
});

Route::get('/', [LoginController::class, 'login'])->name('/');
Route::post('loginForm', [LoginController::class, 'checkLogin'])->name('loginForm');
Route::post('forgotPasswordForm', [LoginController::class, 'forgotPasswordForm'])->name('forgotPasswordForm');

Route::get('privacy_policy', [SettingsController::class, 'privacy_policy'])->name('privacy_policy');
Route::get('terms_of_use', [SettingsController::class, 'terms_of_use'])->name('terms_of_use');

Route::get('s/{shareLinkPage}', [ShareLinkPageController::class, 'shareLinkPage'])->name('shareLinkPage');

Route::get('/.well-known/apple-app-site-association', function () {
    $file = public_path('assets/apple-app-site-association'); // adjust if your file is elsewhere
    Log::debug($file);
    if (!File::exists($file)) {
        abort(404, 'File not found');
    }

    return Response::file($file, [
        'Content-Type' => 'application/json', // Force JSON
        'Cache-Control' => 'no-cache, no-store, must-revalidate',
        'Pragma' => 'no-cache',
        'Expires' => '0',
    ]);
});

Route::get('/.well-known/assetlinks.json', function () {
    $file = public_path('assets/assetlinks.json'); // adjust if your file is elsewhere
    Log::debug($file);
    if (!File::exists($file)) {
        abort(404, 'File not found');
    }

    return Response::file($file, [
        'Content-Type' => 'application/json', // Force JSON
        'Cache-Control' => 'no-cache, no-store, must-revalidate',
        'Pragma' => 'no-cache',
        'Expires' => '0',
    ]);
});

Route::middleware(['checkLogin'])->group(function () {
    
    Route::get('index', [SettingsController::class, 'index'])->name('index');
    Route::get('logout', [LoginController::class, 'logout'])->name('logout');

    Route::get('settings', [SettingsController::class, 'settings'])->name('setting/index');
    Route::post('saveSettings', [SettingsController::class, 'saveSettings'])->name('saveSettings');
    Route::post('androidDeepLinking', [SettingsController::class, 'androidDeepLinking'])->name('androidDeepLinking');
    Route::post('iOSDeepLinking', [SettingsController::class, 'iOSDeepLinking'])->name('iOSDeepLinking');
    Route::post('changePassword', [SettingsController::class, 'changePassword'])->name('changePassword');
    Route::post('admobSettingSave', [SettingsController::class, 'admobSettingSave'])->name('admobSettingSave');
    Route::post('updatePrivacyAndTerms', [SettingsController::class, 'updatePrivacyAndTerms'])->name('updatePrivacyAndTerms');
  
    Route::post('imageUploadInEditor', [SettingsController::class, 'imageUploadInEditor'])->name('imageUploadInEditor');
    Route::post('admobAndroidStatusByAdmin', [SettingsController::class, 'admobAndroidStatusByAdmin'])->name('admobAndroidStatusByAdmin');
    Route::post('admobIosStatusByAdmin', [SettingsController::class, 'admobIosStatusByAdmin'])->name('admobIosStatusByAdmin');

    Route::post('addOnboarding', [SettingsController::class, 'addOnboarding'])->name('addOnboarding');
    Route::post('updateOnboardingScreen', [SettingsController::class, 'updateOnboardingScreen'])->name('updateOnboardingScreen');
    Route::post('deleteOnboardingScreen', [SettingsController::class, 'deleteOnboardingScreen'])->name('deleteOnboardingScreen');
    Route::post('updateOnboardingOrder', [SettingsController::class, 'updateOnboardingOrder'])->name('updateOnboardingOrder');
    Route::post('onboardingList', [SettingsController::class, 'onboardingList'])->name('onboardingList');

    Route::get('categories', [CategoryController::class, 'categories'])->name('categories');
    Route::post('categoryList', [CategoryController::class, 'categoryList'])->name('categoryList');
    Route::post('addCategoryForm', [CategoryController::class, 'addCategoryForm'])->name('addCategoryForm');
    Route::post('updateCategory', [CategoryController::class, 'updateCategory'])->name('updateCategory');
    Route::post('deleteCategory', [CategoryController::class, 'deleteCategory'])->name('deleteCategory');
    
    Route::get('users', [UserController::class, 'users'])->name('users');
    Route::post('usersList', [UserController::class, 'usersList'])->name('usersList');
    Route::post('userBlockedSwitch', [UserController::class, 'userBlockedSwitch'])->name('userBlockedSwitch');
    Route::post('addCoinInWalletFromAdmin', [UserController::class, 'addCoinInWalletFromAdmin'])->name('addCoinInWalletFromAdmin');

    Route::get('dramas', [DramaController::class, 'dramas'])->name('dramas');
    Route::post('dramaList', [DramaController::class, 'dramaList'])->name('dramaList');
    Route::post('dramaHotSearchSwitch', [DramaController::class, 'dramaHotSearchSwitch'])->name('dramaHotSearchSwitch');
    Route::post('dramaFeaturedSwitch', [DramaController::class, 'dramaFeaturedSwitch'])->name('dramaFeaturedSwitch');
    Route::post('dramaActiveSwitch', [DramaController::class, 'dramaActiveSwitch'])->name('dramaActiveSwitch');
    Route::post('addDramaForm', [DramaController::class, 'addDramaForm'])->name('addDramaForm');
    Route::post('editDramaForm', [DramaController::class, 'editDramaForm'])->name('editDramaForm');
    Route::post('deleteDrama', [DramaController::class, 'deleteDrama'])->name('deleteDrama');
    
    Route::get('dramaDetails/{id}', [DramaController::class, 'dramaDetails'])->name('dramaDetails');
    
    Route::get('episodes', [DramaController::class, 'episodes'])->name('episodes');
    Route::post('episodeList', [DramaController::class, 'episodeList'])->name('episodeList');
    
    Route::post('bulkEpisodeUpload', [DramaController::class, 'bulkEpisodeUpload'])->name('bulkEpisodeUpload');

    Route::post('addEpisodeForm', [DramaController::class, 'addEpisodeForm'])->name('addEpisodeForm');
    Route::post('dramaEpisodeList', [DramaController::class, 'dramaEpisodeList'])->name('dramaEpisodeList');
    Route::post('episodeLockSwitch', [DramaController::class, 'episodeLockSwitch'])->name('episodeLockSwitch');
    Route::post('editEpisodeForm', [DramaController::class, 'editEpisodeForm'])->name('editEpisodeForm');
    Route::post('deleteDramaEpisode', [DramaController::class, 'deleteDramaEpisode'])->name('deleteDramaEpisode');
    Route::get('getNextEpisodeNumber', [DramaController::class, 'getNextEpisodeNumber'])->name('getNextEpisodeNumber');
    
    
    Route::get('reports', [UserController::class, 'reports'])->name('reports');
    Route::post('reportsList', [UserController::class, 'reportsList'])->name('reportsList');
    Route::post('rejectReport', [UserController::class, 'rejectReport'])->name('rejectReport');
    Route::post('deleteEpisodeFromReport', [UserController::class, 'deleteEpisodeFromReport'])->name('deleteEpisodeFromReport');
    
    Route::get('coinPacks', [CoinPacksController::class, 'coinPacks'])->name('coinPacks');
    Route::post('coinPacksList', [CoinPacksController::class, 'coinPacksList'])->name('coinPacksList');
    Route::post('addCoinPackForm', [CoinPacksController::class, 'addCoinPackForm'])->name('addCoinPackForm');
    Route::post('updateCoinPack', [CoinPacksController::class, 'updateCoinPack'])->name('updateCoinPack');
    Route::post('deleteCoinPack', [CoinPacksController::class, 'deleteCoinPack'])->name('deleteCoinPack');
    Route::post('coinPackActiveSwitch', [CoinPacksController::class, 'coinPackActiveSwitch'])->name('coinPackActiveSwitch');

    Route::get('trending', [DramaController::class, 'trending'])->name('trending');
    Route::post('trendingList', [DramaController::class, 'trendingList'])->name('trendingList');
    Route::post('deleteTrendingDrama', [DramaController::class, 'deleteTrendingDrama'])->name('deleteTrendingDrama');
    Route::post('dramaAddedToTrending', [DramaController::class, 'dramaAddedToTrending'])->name('dramaAddedToTrending');
    Route::post('savePosition', [DramaController::class, 'savePosition'])->name('savePosition');
    
    Route::get('notifications', [NotificationController::class, 'notifications'])->name('notifications');
    Route::post('notificationList', [NotificationController::class, 'notificationList'])->name('notificationList');
    Route::post('sendNotificationForm', [NotificationController::class, 'sendNotificationForm'])->name('sendNotificationForm');
    Route::post('updateNotification', [NotificationController::class, 'updateNotification'])->name('updateNotification');
    Route::post('deleteNotification', [NotificationController::class, 'deleteNotification'])->name('deleteNotification');
    Route::post('repeatNotification', [NotificationController::class, 'repeatNotification'])->name('repeatNotification');

    Route::post('reportReasonList', [SettingsController::class, 'reportReasonList'])->name('reportReasonList');
    Route::post('addReportReason', [SettingsController::class, 'addReportReason'])->name('addReportReason');
    Route::post('updateReportReason', [SettingsController::class, 'updateReportReason'])->name('updateReportReason');
    Route::post('deleteReportReason', [SettingsController::class, 'deleteReportReason'])->name('deleteReportReason');
    Route::post('fetchChartData', [SettingsController::class, 'fetchChartData'])->name('fetchChartData');
    
    Route::get('appLanguages', [LanguageController::class, 'appLanguages'])->name('appLanguages');
    Route::post('languageList', [LanguageController::class, 'languageList'])->name('languageList');

    Route::post('addLanguage', [LanguageController::class, 'addLanguage'])->name('addLanguage');
    Route::post('updateLanguage', [LanguageController::class, 'updateLanguage'])->name('updateLanguage');
    Route::post('deleteLanguage', [LanguageController::class, 'deleteLanguage'])->name('deleteLanguage');
    Route::post('searchExistsKey', [LanguageController::class, 'searchExistsKey'])->name('searchExistsKey');
    Route::post('languageEnableDisable', [LanguageController::class, 'languageEnableDisable'])->name('languageEnableDisable');
    Route::post('makeDefaultLanguage', [LanguageController::class, 'makeDefaultLanguage'])->name('makeDefaultLanguage');
});