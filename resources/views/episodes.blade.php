@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/episodes.js') }}"></script>
@endsection
@section('content')

<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('Episodes')}}
            </h4>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="episodeTable">
                <thead class="table-light">
                    <tr>
                        <th>{{ __('Info') }}</th>
                        <th>{{ __('Drama') }}</th>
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



@endsection