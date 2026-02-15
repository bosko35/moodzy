@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/notifications.js') }}"></script>
@endsection
@section('content')

<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('Notifications')}}
            </h4>
            <div class="d-flex align-items-center justify-content-between">
                <button data-bs-toggle="modal" data-bs-target="#sendNotificationModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Send Notification')}}</button>
            </div>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="notificationTable">
                <thead class="table-light">
                    <tr>
                        <th>{{ __('Notification')}}</th>
                        <th class="text-end">{{ __('Action')}}</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div>

<div id="sendNotificationModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Send Notification')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="sendNotificationForm" method="POST">
                <div class="modal-body">
                    <div class="row">
                        <div class="form-group">
                            <div class="mb-3">
                                <label for="title" class="form-label">{{ __('Title')}}</label>
                                <input class="form-control" type="text" id="title" name="title" required="">
                            </div>
                        </div>
                        <div class="form-group">
                            <div class="mb-3">
                                <label for="description" class="form-label">{{ __('Description')}}</label>
                                <textarea name="description" id="description" class="form-control" rows="5" required=""></textarea>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">{{ __('Close')}}</button>
                    <button type="submit" class="btn btn-primary">
                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                        {{ __('Send')}}
                        <i class="ms-1 ri-send-plane-2-line"></i>
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<div id="editNotificationModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Edit Notification')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="editNotificationForm" method="POST">
                <div class="modal-body">
                    <div class="row">
                        <input type="hidden" id="notification_id" name="notification_id">
                        <div class="form-group">
                            <div class="mb-3">
                                <label for="title" class="form-label">{{ __('Title')}}</label>
                                <input class="form-control" type="text" id="edit_title" name="title" required="">
                            </div>
                        </div>
                        <div class="form-group">
                            <div class="mb-3">
                                <label for="description" class="form-label">{{ __('Description')}}</label>
                                <textarea name="description" id="edit_description" class="form-control" rows="5" required=""></textarea>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">{{ __('Close')}}</button>
                    <button type="submit" class="btn btn-primary">
                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                        {{ __('Save')}}
                        <i class="ms-1 ri-send-plane-2-line"></i>
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>
 

@endsection