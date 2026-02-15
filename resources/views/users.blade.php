@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/users.js') }}"></script>
@endsection
@section('content')

<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('Users')}}
            </h4>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="usersTable">
                <thead class="table-light">
                    <tr>
                        <th>{{ __('User Id')}}</th>
                        <th>{{ __('Fullname')}}</th>
                        <th>{{ __('Email')}}</th>
                        <th>{{ __('Coin Wallet')}}</th>
                        <th>{{ __('Is Blocked') }}</th>
                        <th>{{ __('Device')}}</th>
                        <th>{{ __('Login')}}</th>
                        <th>{{ __('Created At')}}</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div>

<div id="addCoinModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Add Coins')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="addCoinForm" method="POST">
                <input type="hidden" id="user_id" name="user_id">
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="coin" class="form-label">{{ __('Coins')}}</label>
                        <input class="form-control" type="number" id="coin" name="coin_wallet" required="">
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