<?php

namespace App\Http\Controllers;

use App\Models\Drama;
use App\Models\Episode;
use App\Models\GlobalFunction;
use App\Models\GlobalSettings;
use Illuminate\Http\Request;

class ShareLinkPageController extends Controller
{
    public function shareLinkPage(Request $request)
    {
        $shareLinkPage = $request->shareLinkPage;
        $decoded = base64_decode($shareLinkPage);

        $result = null;
        $type = null;

        if (preg_match('/^episode_(\d+)$/', $decoded, $matches)) {
            $episodeId = (int) $matches[1];
            $result = Episode::find($episodeId);
            $type = 'Episode';
            $title = $result->drama->title .  ' - EP ' . $result->episode_number;
        } elseif (preg_match('/^drama_(\d+)$/', $decoded, $matches)) {
            $dramaId = (int) $matches[1];
            $result = Drama::find($dramaId);
            $type = 'Drama';
            $title = $result->title;
        } else {
            abort(404, "Invalid ID format");
        }

        if (!$result) {
            abort(404, ucfirst($type) . " not found");
        }

        $setting = GlobalSettings::first();
        $imageUrl = GlobalFunction::generateFileUrl($result->thumbnail);

        return view('shareLinkPage', [
            "shareLinkPage"   => $shareLinkPage,
            "decoded"         => $decoded,
            "type"            => $type,
            "data"            => $result,
            "setting"         => $setting,
            "imageUrl"        => $imageUrl,
            "title"           => $title,
        ]);
    }
}
