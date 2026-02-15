@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/dramas.js') }}"></script>
@endsection
@section('content')

<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('Dramas')}}
            </h4>
            <div class="d-flex align-items-center justify-content-between">
                <button data-bs-toggle="modal" data-bs-target="#addDramaModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Add Drama')}}</button>
            </div>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="dramaTable">
                <thead class="table-light">
                    <tr>
                        <th>{{ __('Drama') }}</th>
                        <th>{{ __('Info') }}</th>
                        <th>{{ __('Categories') }}</th>
                        <th>{{ __('Total Episodes') }}</th>
                        <th>{{ __('Hot Search') }}</th>
                        <th>{{ __('Featured') }}</th>
                        <th>{{ __('Active') }}</th>
                        <th  class="text-end">{{ __('Action')}}</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div>

<div id="addDramaModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Add Drama')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="addDramaForm" method="POST">
                <div class="modal-body">
                    <div class="d-flex">
                        <div class="w-100">
                            <div class="mb-3">
                                <label for="title" class="form-label">{{ __('Thumbnail')}}</label>
                                <input type="file" class="form-control" name="thumbnail" id="thumbnail" required accept="image/*" onchange="previewImage(event, 'thumbnailPreview')">
                            </div>
                            <div class="mb-3">
                                <label for="title" class="form-label">{{ __('Title')}}</label>
                                <input class="form-control" type="text" id="title" name="title" required>
                            </div>
                        </div>
                        <div class="thumbnail-preview ms-3">
                            <div class="reelThumbnail">
                                <img id="thumbnailPreview" src="{{ asset('assets/img/placeholder-2.png') }}" alt="table-user" class="object-fit-cover rounded-3 border border img-fluid">
                            </div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label for="title" class="form-label">{{ __('Description')}}</label>
                        <textarea class="form-control" name="description" id="description" required rows="5"></textarea>
                    </div>
                    <div class="mb-3">
                        <label for="categories" class="form-label">{{ __('Select Categories')}}</label>
                        <select name="category_ids[]" class="form-control select2 select2-multiple" data-toggle="select2" id="categories" multiple="multiple" required>
                            @foreach($categories as $category)
                            <option value="{{$category->id}}">{{$category->title}}</option>
                            @endforeach
                        </select>
                    </div>
                    <p class="m-0">*After adding a new drama, you need to activate its switch in order to display the drama.</p>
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

<div id="editDramaModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Edit Drama')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="editDramaForm" method="POST">
                <div class="modal-body">
                    <div class="d-flex">
                        <div class="w-100">
                            <input type="hidden" id="drama_id" name="drama_id">
                            <div class="mb-3">
                                <label for="title" class="form-label">{{ __('Thumbnail')}}</label>
                                <input type="file" class="form-control" name="thumbnail" id="edit_thumbnail" accept="image/*" onchange="previewImage(event, 'editThumbnailPreview')">
                            </div>
                            <div class="mb-3">
                                <label for="title" class="form-label">{{ __('Title')}}</label>
                                <input class="form-control" type="text" id="edit_title" name="title" required>
                            </div>
                        </div>
                        <div class="thumbnail-preview ms-3">
                            <div class="reelThumbnail">
                                <img id="editThumbnailPreview" src="{{ asset('assets/img/placeholder-2.png') }}" alt="table-user" class="object-fit-cover rounded-3 border border img-fluid">
                            </div>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label for="title" class="form-label">{{ __('Description')}}</label>
                        <textarea class="form-control" name="description" id="edit_description" required rows="5"></textarea>
                    </div>
                    <div class="mb-3">
                        <label for="categories" class="form-label">{{ __('Select Categories')}}</label>
                        <select name="category_ids[]" class="form-control select2 select2-multiple" id="edit_categories" data-toggle="select2" multiple="multiple" required>
                            @foreach($categories as $category)
                            <option value="{{$category->id}}">{{$category->title}}</option>
                            @endforeach
                        </select>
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