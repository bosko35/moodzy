<?php

namespace App\Http\Controllers;

use App\Models\CoinPack;
use App\Models\GlobalFunction;
use App\Models\GlobalSettings;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class CoinPacksController extends Controller
{
    public function coinPacks()
    {
        $settings = GlobalSettings::first();
        return view('coinPacks', [
            "settings" => $settings,
        ]);
    }

    public function coinPacksList(Request $request)
    {
        $query = CoinPack::query();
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
                        
            $active = $item->is_active == 1 ? 'checked' : '';

            $activeSwitch = "<div class='d-flex text-end'>
                            <input type='checkbox' rel='{$item->id}' class='coinPackActiveSwitch' id='dSwitch-{$item->id}' {$active} data-switch='primary' />
                            <label for='dSwitch-{$item->id}'></label>
                        </div>";

            $edit = "<a href='#'
                        rel='{$item->id}'
                        data-coins='{$item->coins}'
                        data-bonus_coins='{$item->bonus_coins}'
                        data-playstore_product_id='{$item->playstore_product_id}'
                        data-appstore_product_id='{$item->appstore_product_id}'
                        class='action-btn edit d-flex align-items-center justify-content-center btn border rounded-2 text-success ms-1'>
                        <i class='uil-pen'></i>
                        </a>";

            $delete = "<a href='#' 
                          rel='{$item->id}'
                          class='action-btn delete d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                            <i class='uil-trash-alt'></i>
                        </a>";
            $action = "<span class='d-flex justify-content-end align-items-center'>{$edit}{$delete}</span>";

            $coin_wallet = $item->coins ?? 0;
            $coin = "<i class='ri-copper-coin-line me-1 d-inline-block'></i>{$coin_wallet}";

            return [
                $coin,
                '+ ' . $item->bonus_coins,
                $item->playstore_product_id,
                $item->appstore_product_id,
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

    public function addCoinPackForm(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'coins' => 'required|integer',
            'playstore_product_id' => 'required|string',
            'appstore_product_id' => 'required|string',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }
        
        $coinPack = CoinPack::create([
            'coins' => $request->coins,
            'bonus_coins' => $request->bonus_coins,
            'price' => $request->price,
            'playstore_product_id' => $request->playstore_product_id,
            'appstore_product_id' => $request->appstore_product_id,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Coin Pack Added Successfully.', $coinPack);
    }

    public function updateCoinPack(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'coin_pack_id' => 'required|exists:coin_packs,id',
            'coins' => 'required|integer',
            'playstore_product_id' => 'required|string',
            'appstore_product_id' => 'required|string',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $coinPack = CoinPack::find($request->coin_pack_id);
        $coinPack->update([
            'price' => $request->price,
            'coins' => $request->coins,
            'bonus_coins' => $request->bonus_coins,
            'playstore_product_id' => $request->playstore_product_id,
            'appstore_product_id' => $request->appstore_product_id,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Coin Pack Updated Successfully.', $coinPack);
    }

    public function deleteCoinPack(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'coin_pack_id' => 'required|exists:coin_packs,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $coinPack = CoinPack::find($request->coin_pack_id);
        $coinPack->delete();

        return GlobalFunction::sendSimpleResponse(true, 'Coin Pack Deleted Successfully.');
    }

    public function coinPackActiveSwitch(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'coin_pack_id' => 'required|exists:coin_packs,id',
            'status' => 'required|boolean',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $coinPack = CoinPack::find($request->coin_pack_id);
        $coinPack->is_active = $request->status;
        $coinPack->save();

        return GlobalFunction::sendDataResponse(true, 'Coin Pack Active status changed successfully.', $coinPack);
    }
    
}
