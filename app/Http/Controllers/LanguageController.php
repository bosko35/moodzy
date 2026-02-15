<?php

namespace App\Http\Controllers;

use App\Models\GlobalFunction;
use App\Models\Language;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class LanguageController extends Controller
{ 
    public function appLanguages()
    {
        $languages = Language::all();
        return view('appLanguages', compact('languages'));
    }

    public function languageList(Request $request)
    {
        $query = Language::query();
        $totalData = $query->count();

        $columns = 'id';
        $orderDir = 'desc';
        $limit = $request->input('length');
        $start = $request->input('start');
        $orderColumn = $columns;
        $searchValue = $request->input('search.value');

        if (!empty($searchValue)) {
            $query->where(function ($q) use ($searchValue) {
                $q->where('code', 'LIKE', "%{$searchValue}%")
                ->orWhere('title', 'LIKE', "%{$searchValue}%")
                ->orWhere('localized_title', 'LIKE', "%{$searchValue}%");
            });
        }

        $totalFiltered = $query->count();

        $result = $query->orderBy($orderColumn, $orderDir)
                        ->offset($start)
                        ->limit($limit)
                        ->get();
 
        $itemBaseUrl = GlobalFunction::getItemBaseUrl();
        
        $data = $result->map(function ($item) use ($itemBaseUrl) {
 
            $checkStatus = $item->status == 1 ? 'checked' : '';
            $checkDefault = $item->is_default == 1 ? 'checked' : '';

            $status = "<div class='d-flex text-end'>
                            <input type='checkbox' rel='{$item->id}' class='languageEnableDisableSwitch' id='switch-{$item->code}' {$checkStatus} data-switch='primary' />
                            <label for='switch-{$item->code}'></label>
                        </div>";

            $default = "<div class='d-flex text-end'>
                            <input type='checkbox' rel='{$item->id}' class='makeDefaultLanguage' id='dSwitch-{$item->code}' {$checkDefault} data-switch='primary' />
                            <label for='dSwitch-{$item->code}'></label>
                        </div>";

            $csv = "<a href='{$itemBaseUrl}{$item->csv_file}' download
                        class='btn border rounded-2 text-dark fs-6'>
                        <i class='me-2 uil-down-arrow'></i>
                        ". __('Download CSV') ."
                        </a>";
 
            $edit = "<a href='#'
                        rel='{$item->id}'
                        data-title='{$item->title}'
                        data-code='{$item->code}'
                        data-localized_title='{$item->localized_title}'
                        class='action-btn edit d-flex align-items-center justify-content-center btn border rounded-2 text-success ms-1'>
                        <i class='uil-pen'></i>
                        </a>";

            $delete = "<a href='#' 
                          rel='{$item->id}'
                          class='action-btn delete d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                            <i class='uil-trash-alt'></i>
                        </a>";

            $action = "<span class='d-flex justify-content-start align-items-center'>{$edit}{$delete}</span>";

            return [
                $item->title,
                $item->code,
                $item->localized_title,
                $status,
                $default,
                $csv,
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

    public function addLanguage(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'code' => 'required|unique:languages,code|max:5',
            'title' => 'required|string|max:255',
            'localized_title' => 'required|string|max:255',
            'csv_file' => 'nullable|file|mimes:csv,txt|max:2048', // Optional CSV file validation
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $checkLanguage = Language::where('code', $request->code)->first();
        if ($checkLanguage) {
            return GlobalFunction::sendSimpleResponse(false, 'Language already exists.');
        }

        $language = new Language();
        $language->code = $request->code;
        $language->title = $request->title;
        $language->localized_title = $request->localized_title;

        if ($request->hasFile('csv_file')) {
            $language->csv_file = GlobalFunction::saveFileAndGivePath($request->file('csv_file'));
        }

        $language->save();

        return GlobalFunction::sendDataResponse(true, 'Language Added Successfully.', $language);
    }

    public function updateLanguage(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'language_id' => 'required|exists:languages,id',
            'code' => 'required|max:5|unique:languages,code,' . $request->language_id,
            'title' => 'required|string|max:255',
            'localized_title' => 'required|string|max:255',
            'csv_file' => 'nullable|file|mimes:csv,txt|max:2048',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $language = Language::find($request->language_id);
        if (!$language) {
            return GlobalFunction::sendSimpleResponse(false, 'Language Not Found.');
        }

        $language->code = $request->code;
        $language->title = $request->title;
        $language->localized_title = $request->localized_title;

        if ($request->hasFile('csv_file')) {
            // Delete old file
            GlobalFunction::deleteFile($language->csv_file);

            // Save new file and store path
            $language->csv_file = GlobalFunction::saveFileAndGivePath($request->file('csv_file'));
        }

        $language->save();

        return GlobalFunction::sendDataResponse(true, 'Language Updated Successfully.', $language);
    }

    public function deleteLanguage(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'language_id' => 'required|exists:languages,id',
        ]);
    
        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }
    
        $language = Language::find($request->language_id);
        if (!$language) {
            return GlobalFunction::sendSimpleResponse(false, 'Language Not Found.');
        }
    
        $languageCount = Language::count();
        if ($languageCount <= 1) {
            return GlobalFunction::sendSimpleResponse(false, 'There should be at least one language.');
        }
    
        if ($language->code == 'en' || $language->is_default == 1) {
            return GlobalFunction::sendSimpleResponse(false, "You can't delete this language.");
        }
    
        $language->delete();
    
        return GlobalFunction::sendSimpleResponse(true, 'Language Deleted Successfully');
    }
    
    public function languageEnableDisable(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'language_id' => 'required|exists:languages,id',
            'status' => 'required|boolean',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        $language = Language::find($request->language_id);
        if (!$language) {
            return GlobalFunction::sendSimpleResponse(false, 'Language not found.');
        }

        $language->status = $request->status;
        $language->save();

        return GlobalFunction::sendDataResponse(true, 'Language status changed successfully.', $language);
    }

    public function makeDefaultLanguage(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'language_id' => 'required|exists:languages,id',
        ]);

        if ($validator->fails()) {
            return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
        }

        Language::where('is_default', 1)->update(['is_default' => 0]);

        $language = Language::find($request->language_id);
        $language->status = 1;
        $language->is_default = 1;
        $language->save();

        return GlobalFunction::sendDataResponse(true, 'Default language set successfully', $language);
    }
}
