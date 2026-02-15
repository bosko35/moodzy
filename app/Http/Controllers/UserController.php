<?php

namespace App\Http\Controllers;

use App\Enums\DeviceType;
use App\Enums\LoginType;
use App\Models\Category;
use App\Models\Constants;
use App\Models\Drama;
use App\Models\Episode;
use App\Models\GlobalFunction;
use App\Models\Report;
use App\Models\Trending;
use App\Models\User;
use App\Models\UserAuthToken;
use Carbon\Carbon;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Str;
use Illuminate\Validation\Rules\Enum;

class UserController extends Controller
{
    public function userRegistration(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'identity' => 'required|string',
            'fullname' => 'required|string',
            'email' => 'required|email',
            'login_type' => ["required", new Enum(LoginType::class)],
            'device_type' => ["required", new Enum(DeviceType::class)],
            'device_token' => 'required|string',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::where('identity', $request->identity)->first();

        if ($user) {
            $user->login_type = $request->login_type;
            $user->device_type = $request->device_type;
            $user->device_token = $request->device_token;
            $user->save();

            $userAuthToken = UserAuthToken::where('user_id', $user->id)->first();

            if (!$userAuthToken) {
                $userAuthToken = new UserAuthToken();
                $userAuthToken->user_id = $user->id;
            }

            // Generate unique auth token
            do {
                $authToken = Str::random(120);
            } while (UserAuthToken::where('auth_token', $authToken)->exists());

            $userAuthToken->auth_token = $authToken;
            $userAuthToken->save();

            $user->userAuthToken;

            return GlobalFunction::sendDataResponse(true, 'User Already Exists, Details Updated Successfully.', $user);
        }

        $user = new User();
        $user->identity = $request->identity;
        $user->fullname = $request->fullname;
        $user->email = $request->email;
        $user->login_type = $request->login_type;
        $user->device_type = $request->device_type;
        $user->device_token = $request->device_token;
        $user->save();

        $newToken = new UserAuthToken();
        $newToken->user_id = $user->id;

        do {
            $authToken = Str::random(120);
        } while (UserAuthToken::where('auth_token', $authToken)->exists());

        $newToken->auth_token = $authToken;
        $newToken->save();

        $user = User::find($user->id);

        $user->userAuthToken;

        return GlobalFunction::sendDataResponse(true, 'Registration Successfully.', $user);
    }

    public function editUser(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,id',
            'profile_image' => 'nullable|file|image',
            'should_notify' => 'nullable|integer',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);

        if ($request->hasFile('profile_image')) {
            if (!empty($user->profile_image)) {
                GlobalFunction::deleteFile($user->profile_image);
            }
            $user->profile_image = GlobalFunction::saveFileAndGivePath($request->file('profile_image'));
        }

        $updatableFields = [
            'fullname',
            'saved_drama_ids',
            'saved_episode_ids',
            'should_notify',
        ];

        foreach ($updatableFields as $field) {
            if ($request->has($field)) {
                $user->$field = in_array($field, ['should_notify'])
                    ? (int) $request->input($field)
                    : $request->input($field);
            }
        }

        $user->save();
        $user->userAuthToken;

        return GlobalFunction::sendDataResponse(true, 'User Updated Successfully.', $user);
    }

    public function logout(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        $user->device_token = null;
        $user->save();

        $user->userAuthToken->delete();

        return GlobalFunction::sendSimpleResponse(true, 'User Logged Out Successfully.');
    }

    public function deleteAccount(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        GlobalFunction::deleteFile($user->profile_image);
        $user->delete();

        $user->userAuthToken->delete();

        return GlobalFunction::sendSimpleResponse(true, 'User Deleted Successfully.');
    }

    public function fetchProfileDetail(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        $user->userAuthToken;

        return GlobalFunction::sendDataResponse(true, 'User profile fetched successfully.', $user);
    }

    public function fetchHomePageData(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::where('id', $request->user_id)->first();

        if (!$user) {
            return GlobalFunction::sendSimpleResponse(false, 'User Not Found or Blocked.');
        }

        $featuredDrama = Drama::where('is_featured', Constants::featured)
            ->where('is_active', Constants::active)
            ->inRandomOrder()
            ->get();

        $trendingDrama = Trending::with(['drama' => function ($query) {
            $query->withCount('episodes');
        }])->orderBy('position', 'ASC')->get()->pluck('drama');

        $newReleasedDrama = Drama::orderByDesc('id')
            ->where('is_active', Constants::active)
            ->take(env('HOME_PAGE_NEW_RELEASE_CONTENT_LIMIT'))
            ->get();

        $categories = Category::inRandomOrder()->limit(env('HOME_PAGE_CATEGORY_LIST_LIMIT'))->get();

        $dramaContents = [];
        $totalDramaCount = 0;

        foreach ($categories as $category) {
            $dramaContent = Drama::where('is_active', Constants::active)
                ->whereRaw('FIND_IN_SET(?, category_ids)', [$category->id])
                ->inRandomOrder()
                ->limit(env('HOME_PAGE_CATEGORY_CONTENTS_LIMIT'))
                ->get();

            if ($dramaContent->isNotEmpty()) {
                $category->contents = $dramaContent;
                $totalDramaCount += $dramaContent->count();
                $dramaContents[] = $category;
            }
        }

        $randomCategoryDrama = $totalDramaCount >= 3 ? $dramaContents : [];

        $continueEpisodes = [];
        if ($request->has('episodes_ids')) {
            $episodeIdsArray = array_filter(array_map('trim', explode(',', $request->episodes_ids)));

            $continueEpisodes = Episode::whereIn('id', $episodeIdsArray)
                ->whereHas('drama', function ($query) {
                    $query->where('is_active', Constants::active);
                })
                ->get();
        }

        return response()->json([
            'status' => true,
            'message' => 'Home page data fetched successfully.',
            'data' => [
                'featured' => $featuredDrama,
                'trendingDrama' => $trendingDrama,
                'newReleasedDrama' => $newReleasedDrama,
                'randomCategoryDrama' => $randomCategoryDrama,
                'continueEpisodes' => $continueEpisodes,
            ]
        ]);
    }


    public function users()
    {

        return view('users');
    }

    public function usersList(Request $request)
    {
        $query = User::query();
        $totalData = $query->count();

        $columns = 'id';
        $orderDir = 'desc';
        $limit = $request->input('length');
        $start = $request->input('start');
        $orderColumn = $columns;
        $searchValue = $request->input('search.value');

        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->where('fullname', 'LIKE', "%{$searchValue}%")
                    ->orWhere('email', 'LIKE', "%{$searchValue}%");
            });
        }
        $totalFiltered = $query->count();

        $result = $query->orderBy($orderColumn, $orderDir)
            ->offset($start)
            ->limit($limit)
            ->get();

        $itemBaseUrl = GlobalFunction::getItemBaseUrl();
        $data = $result->map(function ($item) use ($itemBaseUrl) {

            $userCard = GlobalFunction::CommonUserCard($item->id, $itemBaseUrl);

            $deviceType = $item->device_type == 'Android' ? __('Android') : __('iOS');

            if ($item->login_type == "GOOGLE") {
                $loginType = __('GOOGLE');
            } elseif ($item->login_type == "APPLE") {
                $loginType = __('APPLE');
            } elseif ($item->login_type == "EMAIL") {
                $loginType = __('EMAIL');
            } else {
                $loginType = __('UNKNOWN');
            }

            $createdAt = Carbon::parse($item->created_at)->format('d F Y');

            $email = "<span class='itemDescription'>{$item->email}</span>";

            $coin_wallet = $item->coin_wallet ?? 0;
            $coin = "<div class='d-flex align-items-center'>
                        <i class='ri-add-circle-fill me-2 widget-icon cursor-pointer coins' rel='$item->id' ></i>
                        {$coin_wallet}
                    </div>";

            $blocked = $item->is_blocked == 1 ? 'checked' : '';

            $userBlockedSwitch = "<div class='d-flex text-end'>
            <input type='checkbox' rel='{$item->id}' class='userBlockedSwitch' id='bSwitch-{$item->id}' {$blocked} data-switch='primary' />
            <label for='bSwitch-{$item->id}'></label>
        </div>";

            return [
                $item->id,
                $userCard,
                $email,
                $coin,
                $userBlockedSwitch,
                $deviceType,
                $loginType,
                $createdAt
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

    public function userBlockedSwitch(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,id',
            'status' => 'required|boolean',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        $user->is_blocked = $request->status;
        $user->save();

        return GlobalFunction::sendDataResponse(true, 'User block status changed successfully.', $user);
    }

    public function addCoinInWalletFromAdmin(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,id',
            'coin_wallet' => 'required',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        $user->coin_wallet = $user->coin_wallet + $request->coin_wallet;
        $user->save();

        return GlobalFunction::sendDataResponse(true, 'Add coins in wallet from admin successfully.', $user);
    }

    public function reports()
    {
        return view('reports');
    }

    public function reportsList(Request $request)
    {
        $query = Report::query();
        $totalData = $query->count();

        $columns = 'id';
        $orderDir = 'desc';
        $limit = $request->input('length');
        $start = $request->input('start');
        $orderColumn = $columns;
        $searchValue = $request->input('search.value');

        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->Where('email', 'LIKE', "%{$searchValue}%");
            });
        }
        $totalFiltered = $query->count();

        $result = $query->orderBy($orderColumn, $orderDir)
            ->offset($start)
            ->limit($limit)
            ->get();

        $itemBaseUrl = GlobalFunction::getItemBaseUrl();
        $data = $result->map(function ($item) use ($itemBaseUrl) {
            $thumbnailUrl = $item->episode->thumbnail ? $itemBaseUrl . $item->episode->thumbnail : asset('assets/img/placeholder-2.png');
            $contentUrl = $item->episode->content ? $itemBaseUrl . $item->episode->content : asset('assets/img/placeholder-2.png');
            $thumbnail = "<div class='d-flex align-items-center'>
                            <div>{$item->episode->episode_number}</div>
                            <a href='{$contentUrl}' class='reelThumbnail mx-2' 
                                    rel='{$item->episode->id}'
                                    data-content='{$contentUrl}'
                                    data-fancybox>
                                <img src='{$thumbnailUrl}' alt='table-user' class='object-fit-cover rounded-3 border border img-fluid'>
                                <i class='uil-play-circle'></i>
                            </a>
                            <div>
                                <div class='fw-semibold text-dark fs-5 mb-1 d-block'>{$item->episode->title}</div>
                            </div>
                        </div>";

            $urlLink = url('dramaDetails', $item->episode->drama->id);
            $drama = "<a href='{$urlLink}' class='fw-semibold text-dark text-primary-hover fs-5 mb-1 mt-0 d-block'>{$item->episode->drama->title}</a>";

            $email = "<span class='itemDescription'>{$item->email}</span>";

            $userCard = GlobalFunction::CommonUserCard($item->user_id, $itemBaseUrl);

            $reason = "<div>
                        <div class='fw-semibold text-dark fs-5 mb-1 d-block'>{$item->reason}</div>
                        <span class='itemDescription text-muted'>{$item->description}</span>
                    </div>";

            $reject = "<a href='#' 
                    rel='{$item->id}'
                    class='reject d-flex align-items-center justify-content-center btn rounded-2 text-info bg-info-lighten mb-1 py-1 px-2'>
                    <i class='uil-times-circle me-1'></i>
                    " . __('Reject Report') . "
                    </a>";

            $delete = "<a href='#' 
                    rel='{$item->id}'
                    class='delete d-flex align-items-center justify-content-center btn rounded-2 text-danger bg-danger-lighten py-1 px-2'>
                    <i class='uil-trash-alt me-1'></i>
                        " . __('Delete Episode') . "
                    </a>";

            $action = "<span class='d-flex justify-content-start align-items-center flex-column'>{$reject}{$delete}</span>";

            return [
                $thumbnail,
                $reason,
                $email,
                $drama,
                $userCard,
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

    public function rejectReport(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'report_id' => 'required|exists:reports,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $report = Report::find($request->report_id);
        Report::where('episode_id', $report->episode_id)->where('user_id', $report->user_id)->delete();

        return GlobalFunction::sendSimpleResponse(true, 'Reports rejected successfully.');
    }

    public function deleteEpisodeFromReport(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'report_id' => 'required|exists:reports,id',
            'episode_id' => 'required|exists:episodes,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $report = Report::find($request->report_id);

        $episode = Episode::find($report->episode_id);
        GlobalFunction::deleteFile($episode->thumbnail);
        GlobalFunction::deleteFile($episode->content);
        $episode->delete();

        Report::where('episode_id', $report->episode_id)->delete();

        return GlobalFunction::sendSimpleResponse(true, 'Episode deleted successfully.');
    }

    public function addCoinsToWallet(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
            'coins' => 'required|integer',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        $user->coin_wallet += $request->coins;
        $user->save();

        return GlobalFunction::sendDataResponse(true, 'Coins Added To Wallet Successfully.', $user);
    }
}
