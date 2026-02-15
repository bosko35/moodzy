@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/categories.js') }}"></script>
@endsection
@section('content')

<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('Categories')}}
            </h4>
            <div class="d-flex align-items-center justify-content-between">
                <button data-bs-toggle="modal" data-bs-target="#addCategoryModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Add Category')}}</button>
            </div>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="categoryTable">
                <thead class="table-light">
                    <tr>
                        <th class="w-100">{{ __('Title')}}</th>
                        <th class="text-center">{{ __('Total Dramas')}}</th>
                        <th class="text-end">{{ __('Action')}}</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div>

<div id="addCategoryModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Add Category')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="addCategoryForm" method="POST" action="{{ url('addCategoryForm') }}">
                @csrf
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="title" class="form-label">{{ __('Title')}}</label>
                        <input class="form-control" type="text" id="title" name="title" required="">
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">{{ __('Close')}}</button>
                    <button type="submit" class="btn btn-primary">
                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                        {{ __('Save')}}
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<div id="editCategoryModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Edit Category')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="editCategoryForm" method="POST" action="{{ url('updateCategory') }}">
                @csrf
                <div class="modal-body">
                    <input type="hidden" id="category_id" name="category_id">
                    <div class="mb-3">
                        <label for="edit_title" class="form-label">{{ __('Title')}}</label>
                        <input class="form-control" type="text" id="edit_title" name="title" required="">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">{{ __('Close')}}</button>
                    <button type="submit" class="btn btn-primary">
                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                        {{ __('Save')}}
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>


@endsection