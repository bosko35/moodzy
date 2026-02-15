<?php

namespace App\Http\Controllers;

use App\Models\GlobalFunction;
use App\Models\Notification;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class NotificationController extends Controller
{
    public function notifications()
    {
        return view('notifications');
    }

    public function notificationList(Request $request)
    {
        $query = Notification::query();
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

        $data = $result->map(function ($item)  {
               
            $description = "<div class='fw-semibold text-dark text-primary-hover fs-5 mb-1 d-block'>{$item->title}</div>
                            <span class='itemDescription text-muted'>{$item->description}</span>";

            $repeat = "<a href='#'
                            rel='{$item->id}'
                            data-title='{$item->title}'
                            data-description='{$item->description}'
                            class='action-btn repeat d-flex align-items-center justify-content-center btn border rounded-2 text-info ms-1'>
                            <i class='uil-repeat'></i>
                            </a>";
            $edit = '<a href="#"
                        rel="'.$item->id.'"
                        data-title="'.$item->title.'"
                        data-description="'.$item->description.'"
                        class="action-btn edit d-flex align-items-center justify-content-center btn border rounded-2 text-success ms-1">
                        <i class="uil-pen"></i>
                        </a>';

            $delete = "<a href='#' 
                          rel='{$item->id}'
                          class='action-btn delete d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                            <i class='uil-trash-alt'></i>
                        </a>";
            $action = "<span class='d-flex justify-content-end align-items-center'>{$repeat}{$edit}{$delete}</span>";

            return [
                $description,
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

    public function sendNotificationForm(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string',
            'description' => 'required|string',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }
        
        $notification = Notification::create([
            'title' => $request->title,
            'description' => $request->description,
        ]);

        GlobalFunction::notifyAllUsers($request->title, $request->description);

        return GlobalFunction::sendDataResponse(true, 'Notification Send Successfully.', $notification);
    }

    public function updateNotification(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string',
            'description' => 'required|string',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $notification = Notification::find($request->notification_id);
        $notification->update([
            'title' => $request->title,
            'description' => $request->description,
        ]);

        return GlobalFunction::sendDataResponse(true, 'Notification Updated Successfully.', $notification);
    }

    public function deleteNotification(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'notification_id' => 'required|exists:notifications,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $notification = Notification::find($request->notification_id);
        $notification->delete();

        return GlobalFunction::sendSimpleResponse(true, 'Notification Deleted Successfully.');
    }

    public function repeatNotification(Request $request)
    {
        GlobalFunction::notifyAllUsers($request->title, $request->description);
        return GlobalFunction::sendSimpleResponse(true, 'Notification Send Successfully.');
    }
    

}
