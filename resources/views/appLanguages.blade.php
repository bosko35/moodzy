@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/languages.js') }}"></script>
@endsection
@section('content')

<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('App Languages')}}
            </h4>
            <button data-bs-toggle="modal" data-bs-target="#addLanguageModal" class="btn btn-dark">{{ __('Add Language')}}</button>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="languageTable">
                <thead class="table-light">
                    <tr>
                        <th>{{ __('Title')}}</th>
                        <th>{{ __('Code')}}</th>
                        <th>{{ __('Localized Title')}}</th>
                        <th>{{ __('Status')}}</th>
                        <th>{{ __('Default')}}</th>
                        <th>{{ __('CSV File')}}</th>
                        <th  class="text-end">{{ __('Action')}}</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div>

<div id="addLanguageModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Add Language')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="addLanguageForm" method="POST">
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="code" class="form-label">{{ __('Code')}}</label>
                        <input class="form-control" type="text" id="code" name="code" required="">
                    </div>
                    <div class="mb-3">
                        <label for="title" class="form-label">{{ __('Title')}}</label>
                        <input class="form-control" type="text" id="title" name="title" required="">
                    </div>
                    <div class="mb-3">
                        <label for="localized_title" class="form-label">{{ __('Localized Title')}}</label>
                        <input class="form-control" type="text" id="localized_title" name="localized_title" required="">
                    </div>
                    <div class="mb-3">
                        <label for="csv_file" class="form-label">{{ __('CSV File')}}</label>
                        <input type="file" name="csv_file" id="csv_file" class="form-control" accept=".csv" >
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

<div id="editLanguageModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Edit Language')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="editLanguageForm" method="POST">
                <div class="modal-body">
                    <input type="hidden" id="language_id" name="language_id">
                    <div class="mb-3">
                        <label for="code" class="form-label">{{ __('Code')}}</label>
                        <input class="form-control" type="text" id="edit_code" name="code" required="">
                    </div>
                    <div class="mb-3">
                        <label for="title" class="form-label">{{ __('Title')}}</label>
                        <input class="form-control" type="text" id="edit_title" name="title" required="">
                    </div>
                    <div class="mb-3">
                        <label for="localized_title" class="form-label">{{ __('Localized Title')}}</label>
                        <input class="form-control" type="text" id="edit_localized_title" name="localized_title" required="">
                    </div>
                    <div class="mb-3">
                        <label for="edit_csv_file" class="form-label">{{ __('CSV File')}}</label>
                        <input type="file" name="csv_file" id="edit_csv_file" class="form-control" accept=".csv" >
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