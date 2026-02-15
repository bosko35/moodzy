<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Constants;
use App\Models\Drama;
use App\Models\Episode;
use App\Models\GlobalFunction;
use App\Models\GlobalSettings;
use App\Models\Like;
use App\Models\Report;
use App\Models\Trending;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class DramaController extends Controller
{
    public function dramas()
    {
        $categories = Category::orderByDesc('id')->get();
        return view('dramas', compact('categories'));
    }

    public function dramaList(Request $request)
    {
        $query = Drama::query();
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
        $categories = Category::get();
        $data = $result->map(function ($item) use ($itemBaseUrl, $categories) {

            $thumbnailUrl = $item->thumbnail ? $itemBaseUrl . $item->thumbnail : asset('assets/img/placeholder-2.png');
            $thumbnail = "<div class='reelThumbnail'>
                        <img src='{$thumbnailUrl}' alt='table-user' data-fancybox class='object-fit-cover rounded-3 border border img-fluid'>
                    </div>";

            $description = "<a href=" . url('dramaDetails', $item->id) . " class='fw-semibold text-dark text-primary-hover fs-5 mb-1 d-block'>{$item->title}</a><span class='itemDescription text-muted'>{$item->description}</span>";
            $categoryTitles = [];
            foreach (explode(',', $item->category_ids) as $category) {
                foreach ($categories as $value) {
                    if ($value->id == $category) {
                        $title = '<span class="text-body fw-medium">' . $value->title . ' </span>';
                        array_push($categoryTitles, $title);
                    }
                }
            }

            $categoryTitlesString = implode(' ,<br>', $categoryTitles) . ' ,';

            $hotSearch = $item->is_hot_search == 1 ? 'checked' : '';
            $featured = $item->is_featured == 1 ? 'checked' : '';
            $active = $item->is_active == 1 ? 'checked' : '';

            $hotSearchSwitch = "<div class='d-flex text-end'>
                            <input type='checkbox' rel='{$item->id}' class='dramaHotSearchSwitch' id='hSwitch-{$item->id}' {$hotSearch} data-switch='primary' />
                            <label for='hSwitch-{$item->id}'></label>
                        </div>";

            $featuredSwitch = "<div class='d-flex text-end'>
                            <input type='checkbox' rel='{$item->id}' class='dramaFeaturedSwitch' id='switch-{$item->id}' {$featured} data-switch='primary' />
                            <label for='switch-{$item->id}'></label>
                        </div>";

            $activeSwitch = "<div class='d-flex text-end'>
                            <input type='checkbox' rel='{$item->id}' class='dramaActiveSwitch' id='dSwitch-{$item->id}' {$active} data-switch='primary' />
                            <label for='dSwitch-{$item->id}'></label>
                        </div>";


            $view = "<a href=" . url('dramaDetails', $item->id) . " 
                        rel='{$item->id}'
                        class='action-btn d-flex align-items-center justify-content-center btn border rounded-2 text-info ms-1'>
                            <i class='uil-eye'></i>
                        </a>";

            $edit = '<a href="#"
                        rel="' . $item->id . '"
                        data-title="' . $item->title . '"
                        data-description="' . $item->description . '"
                        data-category_ids="' . $item->category_ids . '"
                        data-thumbnail="' . $thumbnailUrl . '"
                        class="action-btn editDrama d-flex align-items-center justify-content-center btn border rounded-2 text-success ms-1">
                        <i class="uil-pen"></i>
                        </a>';

            $delete = "<a href='#' 
                      rel='{$item->id}'
                      class='action-btn delete d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                        <i class='uil-trash-alt'></i>
                    </a>";

            $action = "<span class='d-flex justify-content-start align-items-center'>{$view}{$edit}{$delete}</span>";

            return [
                $thumbnail,
                $description,
                $categoryTitlesString,
                '<div class="text-center">' . count($item->episodes) . '</div>',
                $hotSearchSwitch,
                $featuredSwitch,
                $activeSwitch,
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

    public function dramaHotSearchSwitch(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'drama_id' => 'required|exists:dramas,id',
            'status' => 'required|boolean',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $drama = Drama::find($request->drama_id);
        $drama->is_hot_search = $request->status;
        $drama->save();

        return GlobalFunction::sendDataResponse(true, 'Drama Hot Search status changed successfully.', $drama);
    }

    public function dramaFeaturedSwitch(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'drama_id' => 'required|exists:dramas,id',
            'status' => 'required|boolean',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $drama = Drama::find($request->drama_id);
        $drama->is_featured = $request->status;
        $drama->save();

        return GlobalFunction::sendDataResponse(true, 'Drama Featured status changed successfully.', $drama);
    }

    public function dramaActiveSwitch(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'drama_id' => 'required|exists:dramas,id',
            'status' => 'required|boolean',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $drama = Drama::find($request->drama_id);
        $drama->is_active = $request->status;
        $drama->save();

        if ($request->status == Constants::hide) {
            $trendingData = Trending::where('drama_id', $drama->id)->first();

            $removedIndex = $trendingData->position;

            $trendingData->delete();

            Trending::where('position', '>', $removedIndex)->decrement('position');
        }

        return GlobalFunction::sendDataResponse(true, 'Drama Active status changed successfully.', $drama);
    }

    public function addDramaForm(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'thumbnail' => 'required|image|mimes:jpeg,png,jpg,gif,webp',
            'category_ids' => 'required|array',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $drama = Drama::create([
            'title' => $request->title,
            'description' => $request->description,
            'category_ids' => implode(',', $request->category_ids),
            'thumbnail' => $request->hasFile('thumbnail') ? GlobalFunction::saveFileAndGivePath($request->file('thumbnail')) : null,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Drama Added Successfully', $drama);
    }

    public function dramaDetails($id)
    {
        $drama = Drama::where('id', $id)->first();
        $categoryIds = explode(',', $drama->category_ids);
        $categories = Category::get();
        $categoryTitles = Category::orderByDesc('id')->whereIn('id', $categoryIds)->get()->pluck('title');

        $itemBaseUrl = GlobalFunction::getItemBaseUrl();
        $setting = GlobalSettings::first();

        return view('dramaDetails', compact('drama', 'categories', 'categoryTitles', 'itemBaseUrl', 'setting'));
    }

    public function editDramaForm(Request $request)
    {
        $drama = Drama::find($request->drama_id);
        if ($request->hasFile('thumbnail')) {
            GlobalFunction::deleteFile($drama->thumbnail);
            $thumbnailPath = GlobalFunction::saveFileAndGivePath($request->file('thumbnail'));
        } else {
            $thumbnailPath = $drama->thumbnail;
        }

        $drama->update([
            'title' => $request->title,
            'description' => $request->description,
            'category_ids' => implode(',', $request->category_ids),
            'thumbnail' => $thumbnailPath,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Drama Updated Successfully', $drama);
    }

    public function deleteDrama(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'drama_id' => 'required|exists:dramas,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $drama = Drama::find($request->drama_id);

        $episodes = Episode::where('drama_id', $drama->id)->get();

        foreach ($episodes as $episode) {
            GlobalFunction::deleteFile($episode->thumbnail);
            GlobalFunction::deleteFile($episode->content);

            Report::where('episode_id', $episode->id)->delete();

            $episode->delete();
        }

        Trending::where('drama_id', $drama->id)->delete();

        GlobalFunction::deleteFile($drama->thumbnail);
        $drama->delete();

        return GlobalFunction::sendSimpleResponse(true, 'Category Deleted Successfully');
    }

    public function addEpisodeForm(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'drama_id' => 'required|integer',
            'episode_number' => 'required|integer',
            'coins' => 'required|integer',
            'content' => 'required|file|mimes:mp4,mov,avi,mkv',
            'thumbnail' => 'required|image|mimes:jpeg,png,jpg,gif',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $episode = Episode::create([
            'drama_id' => $request->drama_id,
            'episode_number' => $request->episode_number,
            'content' => $request->hasFile('content') ? GlobalFunction::saveFileAndGivePath($request->file('content')) : null,
            'thumbnail' => $request->hasFile('thumbnail') ? GlobalFunction::saveFileAndGivePath($request->file('thumbnail')) : null,
            'coins' => $request->coins,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Episode Added Successfully', $episode);
    }

    public function dramaEpisodeList(Request $request)
    {
        $query = Episode::where('drama_id', $request->drama_id)->orderBy('episode_number', 'ASC');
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

        $itemBaseUrl = GlobalFunction::getItemBaseUrl();
        $data = $result->map(function ($item) use ($itemBaseUrl) {

            $thumbnailUrl = $item->thumbnail ? $itemBaseUrl . $item->thumbnail : asset('assets/img/placeholder-2.png');
            $contentUrl = $item->content ? $itemBaseUrl . $item->content : asset('assets/img/placeholder-2.png');
            $thumbnail = "<div class='d-flex align-items-center'>
                            <a href='{$contentUrl}' class='reelThumbnail' 
                                    rel='{$item->id}'
                                    data-content='{$contentUrl}'
                                    data-fancybox>
                                <img src='{$thumbnailUrl}' alt='table-user' class='object-fit-cover rounded-3 border border img-fluid'>
                                <i class='uil-play-circle'></i>
                            </a>
                            <div class='mx-2 fw-medium text-dark fs-5 d-block'>" . __('Episode') . " {$item->episode_number}</div>
                        </div>";

            $locked = $item->is_locked == 1 ? 'checked' : '';

            $lockedSwitch = "<div class='d-flex text-end'>
                            <input type='checkbox' rel='{$item->id}' class='episodeLockSwitch' id='switch-{$item->id}' {$locked} data-switch='primary' />
                            <label for='switch-{$item->id}'></label>
                        </div>";

            $edit = '<a href="#"
                        rel="' . $item->id . '"
                        data-drama_id="' . $item->drama_id . '"
                        data-episode_number="' . $item->episode_number . '"
                        data-coins="' . $item->coins . '"
                        data-thumbnail="' . $thumbnailUrl . '"
                        class="action-btn editEpisode d-flex align-items-center justify-content-center btn border rounded-2 text-success ms-1">
                        <i class="uil-pen"></i>
                        </a>';

            $delete = "<a href='#' 
                      rel='{$item->id}'
                      class='action-btn deleteEpisode d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                        <i class='uil-trash-alt'></i>
                    </a>";

            $action = "<span class='d-flex justify-content-end align-items-center'>{$edit}{$delete}</span>";

            return [
                $thumbnail,
                $item->coins,
                $item->likes_count,
                $lockedSwitch,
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

    public function episodeLockSwitch(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'episode_id' => 'required|exists:episodes,id',
            'status' => 'required|boolean',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $episode = Episode::find($request->episode_id);
        $episode->is_locked = $request->status;
        $episode->save();

        return GlobalFunction::sendDataResponse(true, 'Episode Locked status changed successfully.', $episode);
    }

    public function editEpisodeForm(Request $request)
    {
        $episode = Episode::find($request->episode_id);

        if ($request->hasFile('thumbnail')) {
            GlobalFunction::deleteFile($episode->thumbnail);
            $thumbnailPath = GlobalFunction::saveFileAndGivePath($request->file('thumbnail'));
        } else {
            $thumbnailPath = $episode->thumbnail;
        }
        if ($request->hasFile('content')) {
            GlobalFunction::deleteFile($episode->content);
            $contentPath = GlobalFunction::saveFileAndGivePath($request->file('content'));
        } else {
            $contentPath = $episode->content;
        }

        $episode->update([
            'episode_number' => $request->episode_number,
            'coins' => $request->coins,
            'thumbnail' => $thumbnailPath,
            'content' => $contentPath,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Episode Updated Successfully', $episode);
    }

    public function deleteDramaEpisode(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'episode_id' => 'required|exists:episodes,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $episode = Episode::find($request->episode_id);

        GlobalFunction::deleteFile($episode->thumbnail);
        GlobalFunction::deleteFile($episode->content);

        Report::where('episode_id', $episode->id)->delete();

        $episode->delete();

        return GlobalFunction::sendSimpleResponse(true, 'Episode Deleted Successfully.');
    }

    public function episodes()
    {
        $dramas = Drama::orderByDesc('id')->get();
        return view('episodes', compact('dramas'));
    }

    public function episodeList(Request $request)
    {
        $query = Episode::query();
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

        $itemBaseUrl = GlobalFunction::getItemBaseUrl();
        $data = $result->map(function ($item) use ($itemBaseUrl) {

            $thumbnailUrl = $item->thumbnail ? $itemBaseUrl . $item->thumbnail : asset('assets/img/placeholder-2.png');
            $contentUrl = $item->content ? $itemBaseUrl . $item->content : asset('assets/img/placeholder-2.png');
            $thumbnail = "<div class='d-flex align-items-center'>
                            <a href='{$contentUrl}' class='reelThumbnail' 
                                    rel='{$item->id}'
                                    data-content='{$contentUrl}'
                                    data-fancybox>
                                <img src='{$thumbnailUrl}' alt='table-user' class='object-fit-cover rounded-3 border border img-fluid'>
                                <i class='uil-play-circle'></i>
                            </a>
                            <div class='mx-2 fw-medium text-dark fs-5 d-block'>" . __('Episode') . " {$item->episode_number}</div>
                        </div>";

            $urlLink = url('dramaDetails', $item->drama->id);
            $drama = "<a href='{$urlLink}' class='fw-semibold text-dark text-primary-hover fs-5 mb-1 mt-0 d-block'>{$item->drama->title}</a>";

            $locked = $item->is_locked == 1 ? 'checked' : '';

            $lockedSwitch = "<div class='d-flex text-end'>
                            <input type='checkbox' rel='{$item->id}' class='episodeLockSwitch' id='switch-{$item->id}' {$locked} data-switch='primary' />
                            <label for='switch-{$item->id}'></label>
                        </div>";

            $edit = "<a href='#'
                        rel='{$item->id}'
                        data-drama_id='{$item->drama_id}'
                        data-episode_number='{$item->episode_number}'
                        data-coins='{$item->coins}'
                        data-thumbnail='{$thumbnailUrl}'
                        class='action-btn editEpisode d-flex align-items-center justify-content-center btn border rounded-2 text-success ms-1'>
                        <i class='uil-pen'></i>
                        </a>";

            $delete = "<a href='#' 
                      rel='{$item->id}'
                      class='action-btn deleteEpisode d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                        <i class='uil-trash-alt'></i>
                    </a>";

            $action = "<span class='d-flex justify-content-end align-items-center'>{$edit}{$delete}</span>";

            return [
                $thumbnail,
                $drama,
                $item->coins,
                $item->likes_count,
                $lockedSwitch,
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

    public function getNextEpisodeNumber(Request $request)
    {
        $lastEpisode = Episode::where('drama_id', $request->drama_id)->orderBy('episode_number', 'desc')->first();
        $nextEpisodeNumber = $lastEpisode ? $lastEpisode->episode_number + 1 : 1;

        return response()->json([
            'next_episode_number' => $nextEpisodeNumber
        ]);
    }

    public function trending(Request $request)
    {
        $trendingDramaIds = Trending::get()->pluck('drama_id');
        $getItemBaseUrl = GlobalFunction::getItemBaseUrl();
        $dramas = Drama::whereNotIn('id', $trendingDramaIds)->where('is_active', Constants::active)->orderByDesc('id')->select('id', 'title', 'thumbnail')->get();
        return view('trending', compact('dramas', 'getItemBaseUrl'));
    }

    public function trendingList(Request $request)
    {
        $query = Trending::orderBy('position');
        $totalData = $query->count();

        $searchValue = $request->input('search.value');

        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->where('title', 'LIKE', "%{$searchValue}%")
                    ->orWhere('description', 'LIKE', "%{$searchValue}%");
            });
        }

        $totalFiltered = $query->count();

        $result = $query->get();

        $itemBaseUrl = GlobalFunction::getItemBaseUrl();

        $data = $result->map(function ($item) use ($itemBaseUrl) {

            $sortable = "<div data-id='{$item->id}' class='sort-handler grabbable action-btn d-flex align-items-center justify-content-center border rounded-2 text-info'>
                <i class='uil-direction'></i>
            </div>";

            $thumbnailUrl = $item->drama->thumbnail ? $itemBaseUrl . $item->drama->thumbnail : asset('assets/img/placeholder-2.png');
            $thumbnail = "<div class='d-flex align-items-center'>
                            <div class='reelThumbnail'>
                                <img src='{$thumbnailUrl}' alt='table-user' data-fancybox class='object-fit-cover rounded-3 border border img-fluid'>
                            </div>
                            <div class='ms-2 '>
                            <a href=" . url('dramaDetails', $item->drama->id) . " class='fw-semibold text-dark text-primary-hover fs-5 mb-1 d-block'>{$item->drama->title}</a>
                            <span class='itemDescription text-muted'>{$item->drama->description}</span>
                            </div>
                        </div>";

            $delete = "<a href='#' 
                      rel='{$item->id}'
                      class='action-btn delete d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                        <i class='uil-trash-alt'></i>
                    </a>";

            $action = "<span class='d-flex justify-content-end align-items-center'>{$delete}</span>";

            return [
                $sortable,
                $item->position,
                $thumbnail,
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

    public function deleteTrendingDrama(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'trending_id' => 'required|exists:trendings,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $trendingData = Trending::find($request->trending_id);
        $removedIndex = $trendingData->position;

        $trendingData->delete();

        Trending::where('position', '>', $removedIndex)->decrement('position');

        return GlobalFunction::sendSimpleResponse(true, 'Trending Data Deleted Successfully.');
    }

    public function dramaAddedToTrending(Request $request)
    {
        $position = Trending::count() + 1;

        $trending = Trending::create([
            'drama_id' => $request->drama_id,
            'position' => $position,
        ]);

        return response()->json([
            'status' => true,
            'message' => 'Drama Added In Trending Successfully',
            'data' => $trending,
        ]);
    }

    public function savePosition(Request $request)
    {
        $order = $request->order;
        foreach ($order as $index => $id) {
            Trending::where('id', $id)->update(['position' => $index + 1]);
        }
        return GlobalFunction::sendSimpleResponse(true, 'Positions updated successfully.');
    }

    public function fetchSearchPage()
    {
        $hotSearch = Drama::where('is_active', Constants::active)
            ->where('is_hot_search', Constants::hotSearch)
            ->get();

        $newArrivals = Drama::where('is_active', Constants::active)
            ->orderByDesc('id')
            ->limit(6)
            ->get();

        return response()->json([
            'status' => true,
            'message' => 'Fetch Search Page successfully.',
            'data' => [
                'hotSearch' => $hotSearch,
                'newArrivals' => $newArrivals,
            ]
        ]);
    }

    public function searchDrama(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'keyword' => 'required|nullable',
            'start' => 'required|integer',
            'limit' => 'required|integer',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $drama = Drama::where('is_active', Constants::active)
            ->where('title', 'like', '%' . $request->keyword . '%')
            ->offset($request->start)
            ->limit($request->limit)
            ->get();

        return GlobalFunction::sendDataResponse(true, 'Search Drama Successfully.', $drama);
    }

    public function fetchDramaDetail(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'drama_id' => 'required|integer|exists:dramas,id',
            'user_id' => 'required|integer|exists:users,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        $userId = $user->id;

        $drama = Drama::where('id', $request->drama_id)->first();

        if (!$drama) {
            return GlobalFunction::sendSimpleResponse(false, 'Drama Not Found.');
        }

        $relatedDramas = Drama::where('is_active', Constants::active)
            ->where('id', '!=', $drama->id)
            ->where(function ($query) use ($drama) {
                foreach (explode(',', $drama->category_ids) as $category_id) {
                    $query->orWhereRaw("FIND_IN_SET(?, category_ids)", [$category_id]);
                }
            })
            ->inRandomOrder()
            ->limit(10)
            ->get();

        $likedEpisodeIds = Like::where('user_id', $userId)
            ->whereIn('episode_id', $drama->episodes->pluck('id'))
            ->pluck('episode_id')
            ->toArray();

        $episodes = $drama->episodes->map(function ($episode) use ($likedEpisodeIds) {
            $episode->is_liked = in_array($episode->id, $likedEpisodeIds);
            return $episode;
        });

        $drama->episodes = $episodes;
        $drama->moreLikeThis = $relatedDramas;

        return GlobalFunction::sendDataResponse(true, 'Fetch Drama Detail Successfully.', $drama);
    }

    public function fetchDramaEpisodes(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'drama_id' => 'required|integer|exists:dramas,id',
            'user_id' => 'required|integer|exists:users,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        $userId = $user->id;

        $drama = Drama::where('id', $request->drama_id)->first();

        if (!$drama) {
            return GlobalFunction::sendSimpleResponse(false, 'Drama Not Found.');
        }

        $likedEpisodeIds = Like::where('user_id', $userId)
            ->whereIn('episode_id', $drama->episodes->pluck('id'))
            ->pluck('episode_id')
            ->toArray();

        $episodes = $drama->episodes->map(function ($episode) use ($likedEpisodeIds) {
            $episode->is_liked = in_array($episode->id, $likedEpisodeIds);
            return $episode;
        });

        $drama->episodes = $episodes;

        return GlobalFunction::sendDataResponse(true, 'Fetch Drama Detail Successfully.', $drama);
    }

    public function fetchDramaByCategoryId(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'category_id' => 'required|integer|exists:categories,id',
            'start' => 'required|integer',
            'limit' => 'required|integer',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $drama = Drama::where('is_active', Constants::active)
            ->whereRaw('FIND_IN_SET(?, category_ids)', $request->category_id)
            ->offset($request->start)
            ->limit($request->limit)
            ->get();

        return GlobalFunction::sendDataResponse(true, 'Fetch Drama By Category Id Successfully.', $drama);
    }

    public function fetchPreviewEpisodes(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'limit' => 'required|integer|min:1',
            'user_id' => 'required|integer|exists:users,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);

        $previewEpisodes = Episode::whereHas('drama', function ($query) {
            $query->where('is_active', Constants::active);
        })
            ->where('episode_number', 1)
            ->with('drama')
            ->inRandomOrder()
            ->limit($request->limit)
            ->get();

        $likedEpisodeIds = Like::where('user_id', $user->id)
            ->whereIn('episode_id', $previewEpisodes->pluck('id'))
            ->pluck('episode_id')
            ->toArray();

        $previewEpisodes->map(function ($episode) use ($likedEpisodeIds) {
            $episode->is_liked = in_array($episode->id, $likedEpisodeIds);
            return $episode;
        });

        return GlobalFunction::sendDataResponse(true, 'Fetched first preview episodes successfully.', $previewEpisodes);
    }

    public function unlockEpisodeWithCoin(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
            'episode_id' => 'required|integer|exists:episodes,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);
        $episode = Episode::where('id', $request->episode_id)
            ->where('is_locked', Constants::locked)
            ->first();

        if (!$episode) {
            return GlobalFunction::sendSimpleResponse(false, 'Episode not found or already unlocked.');
        }

        $unlockedEpisodes = explode(',', $user->unlocked_episode_ids ?? '');

        if (in_array($request->episode_id, $unlockedEpisodes)) {
            return GlobalFunction::sendDataResponse(true, 'Episode already unlocked. You can watch it.', $episode);
        }

        $unlockCost = $episode->coins;

        if ($user->coin_wallet < $unlockCost) {
            return GlobalFunction::sendSimpleResponse(false, 'Insufficient coins.');
        }

        $user->coin_wallet -= $unlockCost;
        $user->save();

        $unlockedEpisodes[] = $request->episode_id;
        $user->unlocked_episode_ids = implode(',', $unlockedEpisodes);
        $user->save();

        return GlobalFunction::sendDataResponse(true, 'Episode unlocked successfully.', $episode);
    }

    public function likeDislikeEpisode(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
            'episode_id' => 'required|integer|exists:episodes,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $userId = $request->user_id;
        $episodeId = $request->episode_id;

        $existingLike = Like::where('user_id', $userId)
            ->where('episode_id', $episodeId)
            ->first();

        if ($existingLike) {
            $existingLike->delete();

            Episode::where('id', $episodeId)->decrement('likes_count');

            return GlobalFunction::sendDataResponse(true, 'Like removed successfully.', Episode::find($episodeId));
        } else {
            Like::create([
                'user_id' => $userId,
                'episode_id' => $episodeId
            ]);

            Episode::where('id', $episodeId)->increment('likes_count');

            return GlobalFunction::sendDataResponse(true, 'Episode liked successfully.', Episode::find($episodeId));
        }
    }

    public function fetchSavedDrama(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
            'start' => 'required|integer|min:0',
            'limit' => 'required|integer|min:1',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);

        $savedDramaIds = explode(',', $user->saved_drama_ids);

        if (empty($savedDramaIds) || $savedDramaIds[0] == '') {
            return GlobalFunction::sendSimpleResponse(false, 'No saved dramas found.');
        }

        $savedDramas = Drama::whereIn('id', $savedDramaIds)
            ->where('is_active', Constants::active)
            ->offset($request->start)
            ->limit($request->limit)
            ->get();

        return GlobalFunction::sendDataResponse(true, 'Fetched saved dramas successfully.', $savedDramas);
    }

    public function fetchSavedEpisodes(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
            'start' => 'required|integer|min:0',
            'limit' => 'required|integer|min:1',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);

        $savedEpisodeIds = explode(',', $user->saved_episode_ids);

        if (empty($savedEpisodeIds) || $savedEpisodeIds[0] == '') {
            return GlobalFunction::sendSimpleResponse(false, 'No saved episodes found.');
        }

        $savedEpisodes = Episode::whereIn('id', $savedEpisodeIds)
            ->whereHas('drama', function ($query) {
                $query->where('is_active', Constants::active);
            })
            ->with('drama')
            ->offset($request->start)
            ->limit($request->limit)
            ->get();

        return GlobalFunction::sendDataResponse(true, 'Fetched saved episodes successfully.', $savedEpisodes);
    }

    public function fetchUnlockedEpisodes(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
            'start' => 'required|integer|min:0',
            'limit' => 'required|integer|min:1',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $user = User::find($request->user_id);

        $unlockedEpisodeIds = explode(',', $user->unlocked_episode_ids);

        $unlockedEpisodes = Episode::whereIn('id', $unlockedEpisodeIds)
            ->whereHas('drama', function ($query) {
                $query->where('is_active', Constants::active);
            })
            ->with('drama')
            ->offset($request->start)
            ->limit($request->limit)
            ->get();

        return GlobalFunction::sendDataResponse(true, 'Fetched unlocked episodes successfully.', $unlockedEpisodes);
    }

    public function submitEpisodeReport(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|integer|exists:users,id',
            'episode_id' => 'required|numeric',
            'reason' => 'required|string',
            'description' => 'required|string',
            'email' => 'required|string',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $report = Report::create([
            'episode_id' => $request->episode_id,
            'reason' => $request->reason,
            'description' => $request->description,
            'email' => $request->email,
            'user_id' => $request->user_id,
        ]);

        $report = $report->fresh();

        return GlobalFunction::sendDataResponse(true, 'Report Submitted Successfully.', $report);
    }

    public function fetchEpisodesByIds(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'episodes_ids' => 'required|string',
            'start' => 'required|integer|min:0',
            'limit' => 'required|integer|min:1',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $episodeIdsArray = array_filter(array_map('trim', explode(',', $request->episodes_ids)));

        if (empty($episodeIdsArray)) {
            return GlobalFunction::sendSimpleResponse(false, 'No episode IDs provided.');
        }

        $episodes = Episode::whereIn('id', $episodeIdsArray)
            ->whereHas('drama', function ($query) {
                $query->where('is_active', Constants::active);
            })
            ->with('drama')
            ->offset($request->start)
            ->limit($request->limit)
            ->get();

        if ($episodes->isEmpty()) {
            return GlobalFunction::sendSimpleResponse(false, 'No active episodes found.');
        }

        return GlobalFunction::sendDataResponse(true, 'Fetched continue episodes successfully.', $episodes);
    }

    public function bulkEpisodeUpload(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'drama_id' => 'required|integer|exists:dramas,id',
            'episodes'   => 'required|array|max:10', // ✅ limit max 10
            'episodes.*' => 'required|file|mimes:mp4,mov,avi,mkv',
            'thumbnails.*' => 'nullable|image|mimes:jpeg,png,jpg,gif',
            'coins' => 'required|integer',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $dramaId = $request->drama_id;
        $coins = $request->coins;

        $episodes = $request->file('episodes');
        $thumbnails = $request->file('thumbnails', []);

        // ✅ Sort videos numerically by filename (1.mp4, 2.mp4 ...)
        usort($episodes, function ($a, $b) {
            return intval(pathinfo($a->getClientOriginalName(), PATHINFO_FILENAME))
                <=> intval(pathinfo($b->getClientOriginalName(), PATHINFO_FILENAME));
        });

        // ✅ Sort thumbnails too
        if (!empty($thumbnails)) {
            usort($thumbnails, function ($a, $b) {
                return intval(pathinfo($a->getClientOriginalName(), PATHINFO_FILENAME))
                    <=> intval(pathinfo($b->getClientOriginalName(), PATHINFO_FILENAME));
            });
        }

        foreach ($episodes as $index => $videoFile) {
            $episodeNumber = intval(pathinfo($videoFile->getClientOriginalName(), PATHINFO_FILENAME));
            $videoPath = GlobalFunction::saveFileAndGivePath($videoFile);

            $thumbPath = null;
            foreach ($thumbnails as $thumbFile) {
                if (intval(pathinfo($thumbFile->getClientOriginalName(), PATHINFO_FILENAME)) === $episodeNumber) {
                    $thumbPath = GlobalFunction::saveFileAndGivePath($thumbFile);
                    break;
                }
            }

            Episode::updateOrCreate(
                ['drama_id' => $dramaId, 'episode_number' => $episodeNumber],
                [
                    'content' => $videoPath,
                    'thumbnail' => $thumbPath,
                    'coins' => $coins,
                ]
            );
        }

        return GlobalFunction::sendSimpleResponse(true, 'Episodes uploaded successfully!');
    }

    public function fetchDramaByEpisodeId(Request $request)
    {

        $validator = Validator::make($request->all(), [
            'episode_id' => 'required|integer|exists:episodes,id',
            'user_id' => 'required|integer|exists:users,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $episode = Episode::with('drama.episodes')->find($request->episode_id);

        if (!$episode || !$episode->drama) {
            return GlobalFunction::sendSimpleResponse(false, 'Drama not found.');
        }

        $drama = $episode->drama;
        $userId = $request->user_id;

        $likedEpisodeIds = Like::where('user_id', $userId)
            ->whereIn('episode_id', $drama->episodes->pluck('id'))
            ->pluck('episode_id')
            ->toArray();

        $drama->episodes->transform(function ($ep) use ($likedEpisodeIds) {
            $ep->is_liked = in_array($ep->id, $likedEpisodeIds);
            return $ep;
        });

        return GlobalFunction::sendDataResponse(true, 'Drama fetched successfully.', $drama);
    }
}
