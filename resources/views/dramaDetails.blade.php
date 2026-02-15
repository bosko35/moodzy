@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/dramas.js') }}"></script>
@endsection
@section('content')

<input type="hidden" id="drama_id_main" value="{{ $drama->id }}">

<div class="card">
    <div class="card-body p-2" id="reloadContent">
        <div class="row">
            <div class="col-xl-10">
                <div class="d-flex">
                    <div class='reelThumbnail'>
                        <img src='{{ $itemBaseUrl . $drama->thumbnail }}' alt='table-user' data-fancybox class='object-fit-cover rounded-3 border border img-fluid'>
                    </div>
                    <div class="ms-2 d-flex flex-column align-items-center-center justify-content-between">
                        <div class="">
                            <h4 class="fw-semibold text-dark fs-5 mb-1 mt-0 d-block">{{$drama->title}}</h4>
                            <p class="mb-2 text-muted"> {{$drama->description}} </p>
                        </div>
                        <div class="gap-1 d-inline-flex flex-wrap">
                            @foreach($categoryTitles as $categoryTitle)
                            <span class="badge bg-secondary-lighten px-2 fw-medium fs-5 rounded-pill text-secondary border">
                                {{ $categoryTitle }}
                            </span>
                            @endforeach
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-xl-2 d-flex justify-content-between flex-column">
                <div class="edit-delete-btn">
                    <span class="d-flex justify-content-end align-items-center">
                        <a href="#"
                            rel="{{$drama->id}}"
                            data-title="{{$drama->title}}"
                            data-description="{{$drama->description}}"
                            data-thumbnail="{{$itemBaseUrl . $drama->thumbnail}}"
                            data-category_ids="{{$drama->category_ids}}"
                            class="action-btn editDrama d-flex align-items-center justify-content-center btn border rounded-2 text-success ms-1">
                            <i class="uil-pen"></i>
                        </a>
                        <a href="#"
                            rel="{{$drama->id}}"
                            class="action-btn deleteDrama d-flex align-items-center justify-content-center btn border rounded-2 text-danger ms-1">
                            <i class="uil-trash-alt"></i>
                        </a>
                    </span>
                </div>
                <div class="mt-2">
                    <div class="d-flex align-items-center justify-content-end mb-2">
                        <label for="" class="form-label m-0 me-1">{{ __('Featured')}}</label>
                        <div class="switch d-flex justify-content-start align-items-center">
                            <input type="checkbox" id="drama-{{$drama->id}}" rel="{{$drama->id}}" class="dramaFeaturedSwitch" data-switch="none" {{$drama->is_featured == 1 ? 'checked' : ''}}>
                            <label for="drama-{{$drama->id}}"></label>
                        </div>
                    </div>
                    <div class="d-flex align-items-center justify-content-end">
                        <label for="" class="form-label m-0 me-1">{{ __('Active')}}</label>
                        <div class="switch d-flex justify-content-start align-items-center">
                            <input type="checkbox" id="drama-active-{{$drama->id}}" rel="{{$drama->id}}" class="dramaActiveSwitch" data-switch="none" {{$drama->is_active == 1 ? 'checked' : ''}}>
                            <label for="drama-active-{{$drama->id}}"></label>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('Episodes') }}
            </h4>
            <div class="d-flex align-items-center justify-content-between gap-2">
                <button data-bs-toggle="modal" data-bs-target="#addEpisodeModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Add Episode')}}</button>
                <button data-bs-toggle="modal" data-bs-target="#bulkEpisodeModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Add Bulk Episodes')}}</button>
            </div>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="dramaEpisodeTable">
                <thead class="table-light">
                    <tr>
                        <th>{{ __('Info') }}</th>
                        <th>{{ __('Coins') }}</th>
                        <th>{{ __('Likes count') }}</th>
                        <th>{{ __('Locked') }}</th>
                        <th class="text-end">{{ __('Action')}}</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div>

<div id="bulkEpisodeModal" class="modal fade" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title">{{ __('Bulk Episode Upload') }}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form id="bulkEpisodeForm" enctype="multipart/form-data">
                <div class="modal-body">
                    <input type="hidden" name="drama_id" value="{{ $drama->id }}">

                    <div class="mb-3">
                        <label class="form-label">{{ __('Episode Files (Videos)') }}</label>
                        <input type="file" class="form-control" name="episodes[]" multiple accept="video/*" required>
                        <small class="text-muted">
                            You can select up to <b>10 videos</b> at once in bulk.
                        </small>
                        <small class="text-muted">
                            Upload files like <b>1.mp4, 2.mp4, 3.mp4</b>. Thumbnails will be auto-generated.
                        </small>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">{{ __('Coins per episode') }}</label>
                        <input type="number" class="form-control" name="coins" value="{{ $setting->episode_unlock_price }}" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">{{ __('Close') }}</button>
                    <button type="submit" class="btn btn-primary">
                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status"></span>
                        {{ __('Upload') }}
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>



<div id="addEpisodeModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Add Episode')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="addEpisodeForm" method="POST">
                <div class="modal-body">
                    <input class="form-control" type="hidden" name="drama_id" value="{{$drama->id}}">
                    <div class="row">
                        <div class="col-lg-6 mb-3">
                            <label for="title" class="form-label">{{ __('Episode Number')}}</label>
                            <input class="form-control" type="number" id="episode_number" name="episode_number" required>
                        </div>
                        <div class="col-lg-6 mb-3">
                            <label for="coins" class="form-label">{{ __('Coins To unlock')}}</label>
                            <input class="form-control" type="number" id="coins" name="coins" required value="{{$setting->episode_unlock_price}}">
                        </div>
                    </div>
                    <div class="d-flex">
                        <div class="w-100">
                            <div class="mb-3">
                                <label for="title" class="form-label">{{ __('Content')}}</label>
                                <input type="file" class="form-control" name="content" id="content" required accept="video/*">
                            </div>
                            <div>
                                <label for="thumbnail" class="form-label">{{ __('Thumbnail (optional)')}}</label>
                                <input type="file" class="form-control" name="thumbnail_override" id="thumbnail" accept="image/*">
                            </div>
                        </div>
                        <div class="thumbnail-preview ms-3">
                            <div class="reelThumbnail">
                                <img id="thumbnailPreview" src="{{ asset('assets/img/placeholder-2.png') }}" alt="table-user" class="object-fit-cover rounded-3 border border img-fluid">
                            </div>
                        </div>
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

<div id="editDramaModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Edit Drama')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="editDramaDetailPageForm" method="POST">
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