@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/coinPacks.js') }}"></script>
@endsection
@section('content')

<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('Coin Packs')}}
            </h4>
            <div class="d-flex align-items-center justify-content-between">
                <button data-bs-toggle="modal" data-bs-target="#addCoinPackModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Add Coin Pack')}}</button>
            </div>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="coinPacksTable">
                <thead class="table-light">
                    <tr>
                        <th>{{ __('Coins')}}</th>
                        <th>{{ __('Bonus Coins')}}</th>
                        <th>{{ __('Playstore Product Id')}}</th>
                        <th>{{ __('Appstore Product Id')}}</th>
                        <th>{{ __('Active')}}</th>
                        <th class="text-end">{{ __('Action')}}</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div>

<div id="addCoinPackModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Add Coin Pack')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="addCoinPackForm" method="POST">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 form-group">
                            <div class="mb-3">
                                <label for="coins" class="form-label">{{ __('Coins')}}</label>
                                <input class="form-control" type="number" id="coins" name="coins" required="">
                            </div>
                        </div>
                        <div class="col-md-6 form-group">
                            <div class="mb-3">
                                <label for="bonus_coins" class="form-label">{{ __('Bonus Coins')}}</label>
                                <input class="form-control" type="number" id="bonus_coins" name="bonus_coins" required="">
                            </div>
                        </div>
                    </div>
                    <div class="form-group">
                         <div class="mb-3">
                            <label for="playstore_product_id" class="form-label">{{ __('Playstore Product Id')}}</label>
                            <input class="form-control" type="text" id="playstore_product_id" name="playstore_product_id" required="">
                        </div>
                    </div>
                    <div class="form-group">
                         <div>
                            <label for="appstore_product_id" class="form-label">{{ __('Appstore Product Id')}}</label>
                            <input class="form-control" type="text" id="appstore_product_id" name="appstore_product_id" required="">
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

<div id="editCoinPackModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Edit Coin Pack')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="editCoinPackForm" method="POST">
                <div class="modal-body">
                    <div class="row">
                        <input type="hidden" id="coin_pack_id" name="coin_pack_id">
                        <div class="col-md-6 form-group">
                            <div class="mb-3">
                                <label for="coins" class="form-label">{{ __('Coins')}}</label>
                                <input class="form-control" type="number" id="edit_coins" name="coins" required="">
                            </div>
                        </div>
                        <div class="col-md-6 form-group">
                            <div class="mb-3">
                                <label for="bonus_coins" class="form-label">{{ __('Bonus Coins')}}</label>
                                <input class="form-control" type="number" id="edit_bonus_coins" name="bonus_coins" required="">
                            </div>
                        </div>
                    </div>
                     <div class="form-group">
                         <div class="mb-3">
                            <label for="playstore_product_id" class="form-label">{{ __('Playstore Product Id')}}</label>
                            <input class="form-control" type="text" id="edit_playstore_product_id" name="playstore_product_id" required="">
                        </div>
                    </div>
                    <div class="form-group">
                        <div>
                            <label for="appstore_product_id" class="form-label">{{ __('Appstore Product Id')}}</label>
                            <input class="form-control" type="text" id="edit_appstore_product_id" name="appstore_product_id" required="">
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

@endsection