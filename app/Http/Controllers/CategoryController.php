<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Constants;
use App\Models\Drama;
use App\Models\GlobalFunction;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class CategoryController extends Controller
{
    public function categories()
    {
        return view('categories');
    }

    public function addCategoryForm(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required|string|max:255|unique:categories,title,NULL,id',
        ]);

        if ($validator->fails()) {
            if ($request->ajax()) {
                return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
            }
            return redirect()->back()->withErrors($validator)->withInput();
        }

        $category = Category::create([
            'title' => $request->title,
        ]);

        if ($request->ajax()) {
            return GlobalFunction::sendDataResponse(true, 'Category Added Successfully', $category);
        }
        return redirect()->back()->with('success', 'Category Added Successfully');
    }

    public function categoryList(Request $request)
    {
        $limit       = (int) $request->input('length', 10);
        $start       = (int) $request->input('start', 0);
        $orderColumn = 'id';
        $orderDir    = 'desc';
        $searchValue = $request->input('search.value');

        $base = Category::query();

        $totalData = (clone $base)->count();

        if (!empty($searchValue)) {
            $base->where('title', 'like', "%{$searchValue}%");
        }

        $totalFiltered = (clone $base)->count();

        $result = (clone $base)
            ->addSelect([
                'dramas_count' => Drama::selectRaw('COUNT(*)')
                    ->where('is_active', Constants::active)
                    ->whereRaw('FIND_IN_SET(categories.id, REPLACE(category_ids, " ", ""))'),
            ])
            ->orderBy($orderColumn, $orderDir)
            ->offset($start)
            ->limit($limit)
            ->get();

        $data = $result->map(function ($item) {

            $dramasCount = '<span class="text-center w-100 d-block">'. (int) $item->dramas_count .'</span>';

            $title = "<span class='table-user'>
                    <span class='text-body fw-medium'>{$item->title}</span>
                  </span>";

            $edit = '<a href="#"
                    rel="' . $item->id . '"
                    data-title="' . $item->title . '"
                    class="action-btn edit d-flex align-items-center justify-content-center btn border rounded-2 text-success ms-1">
                    <i class="uil-pen"></i>
                 </a>';

            $delete = "<a href='#' 
                      rel='{$item->id}'
                      class='action-btn delete d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1'>
                        <i class='uil-trash-alt'></i>
                   </a>";

            $action = "<span class='d-flex justify-content-start align-items-center'>{$edit}{$delete}</span>";

            return [
                $title,
                $dramasCount,
                $action,
            ];
        });


        $json_data = [
            'draw'            => (int) $request->input('draw'),
            'recordsTotal'    => $totalData,
            'recordsFiltered' => $totalFiltered,
            'data'            => $data,
        ];

        return response()->json($json_data);
    }

    public function updateCategory(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'category_id' => 'required|exists:categories,id',
            'title' => 'required|string|max:255|unique:categories,title'
        ]);

        if ($validator->fails()) {
            if ($request->ajax()) {
                return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
            }
            return redirect()->back()->withErrors($validator);
        }

        $category = Category::find($request->category_id);
        $category->update(['title' => $request->title]);

        if ($request->ajax()) {
            return GlobalFunction::sendDataResponse(true, 'Category Updated Successfully', $category);
        }
        return redirect()->back()->with('success', 'Category Updated Successfully');
    }

    public function deleteCategory(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'category_id' => 'required|exists:categories,id',
        ]);

        if ($validator->fails()) {
            if ($request->ajax()) {
                return GlobalFunction::sendSimpleResponse(false, $validator->errors()->first());
            }
            return redirect()->back()->withErrors($validator);
        }

        $categoryId = $request->category_id;
        $category = Category::find($categoryId);
        $dramas = Drama::where('category_ids', 'LIKE', "%$categoryId%")->get();

        foreach ($dramas as $drama) {
            $categoryIdsArray = explode(',', $drama->category_ids);

            $filteredCategoryIds = array_filter($categoryIdsArray, function ($id) use ($categoryId) {
                return $id != $categoryId;
            });

            $updatedCategoryIds = implode(',', $filteredCategoryIds);

            $drama->update(['category_ids' => $updatedCategoryIds]);
        }

        $category->delete();

        if ($request->ajax()) {
            return GlobalFunction::sendSimpleResponse(true, 'Category Deleted Successfully');
        }
        return redirect()->back()->with('success', 'Category Deleted Successfully');
    }
}
