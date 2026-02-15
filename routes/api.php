<?php

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

use App\Http\Controllers\DramaController;
use App\Http\Controllers\SettingsController;
use App\Http\Controllers\UserController;
use Illuminate\Support\Facades\Route;

// Group routes with common middleware
Route::middleware('checkHeader')->group(function () {


    Route::prefix('user')->group(function () {
        Route::post('register', [UserController::class, 'userRegistration']);
    });

    Route::post('fetchSettings', [SettingsController::class, 'fetchSettings']);

    Route::middleware('authorizeUser')->group(function () {

        // User Routes
        Route::prefix('user')->group(function () {
            Route::post('edit', [UserController::class, 'editUser']);

            Route::post('buyCoins', [SettingsController::class, 'buyCoins']);
            Route::post('addCoinsToWallet', [UserController::class, 'addCoinsToWallet']);

            Route::post('fetchProfileDetail', [UserController::class, 'fetchProfileDetail']);

            Route::post('logout', [UserController::class, 'logout']);
            Route::post('deleteAccount', [UserController::class, 'deleteAccount']);
        });

        // Drama
        Route::prefix('drama')->group(function () {
            Route::post('fetchHomePageData', [UserController::class, 'fetchHomePageData']);

            Route::post('fetchSearchPage', [DramaController::class, 'fetchSearchPage']);
            Route::post('searchDrama', [DramaController::class, 'searchDrama']);
            Route::post('fetchDramaDetail', [DramaController::class, 'fetchDramaDetail']);

            Route::post('fetchDramaByCategoryId', [DramaController::class, 'fetchDramaByCategoryId']);
            Route::post('fetchDramaByEpisodeId', [DramaController::class, 'fetchDramaByEpisodeId']);

            Route::post('fetchSavedDrama', [DramaController::class, 'fetchSavedDrama']);
        });

        // episode
        Route::prefix('episode')->group(function () {
            Route::post('fetchUnlockedEpisodes', [DramaController::class, 'fetchUnlockedEpisodes']);

            Route::post('fetchPreviewEpisodes', [DramaController::class, 'fetchPreviewEpisodes']);
            Route::post('likeDislikeEpisode', [DramaController::class, 'likeDislikeEpisode']);

            Route::post('unlockEpisodeWithCoin', [DramaController::class, 'unlockEpisodeWithCoin']);

            Route::post('fetchDramaEpisodes', [DramaController::class, 'fetchDramaEpisodes']);
            Route::post('submitEpisodeReport', [DramaController::class, 'submitEpisodeReport']);

            Route::post('fetchSavedEpisodes', [DramaController::class, 'fetchSavedEpisodes']);
            Route::post('fetchEpisodesByIds', [DramaController::class, 'fetchEpisodesByIds']);
        });
    });
});
