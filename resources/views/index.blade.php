@extends('include.app')

@section('script')
<script src="{{ asset('assets/script/index.js') }}"></script>

@endsection
@section('content')



<div class="row">
    <div class="col-12">
        <div class="card">
            <div class="card-header border-bottom d-flex align-items-center">
                <h4 class="header-title me-auto">{{__('User Analytics')}}</h4>
                <div class="d-flex align-content-around gap-1">
                    <select class="picker form-control px-1 text-center" name="month" id="months">
                        <option value="01">{{ __('January') }}</option>
                        <option value="02">{{ __('February') }}</option>
                        <option value="03">{{ __('March') }}</option>
                        <option value="04">{{ __('April') }}</option>
                        <option value="05">{{ __('May') }}</option>
                        <option value="06">{{ __('June') }}</option>
                        <option value="07">{{ __('July') }}</option>
                        <option value="08">{{ __('August') }}</option>
                        <option value="09">{{ __('September') }}</option>
                        <option value="10">{{ __('October') }}</option>
                        <option value="11">{{ __('November') }}</option>
                        <option value="12">{{ __('December') }}</option>
                    </select>
                    <select class="picker form-control px-1 text-center" name="year" id="years">
                        <option value="2025">2025</option>
                        <option value="2026">2026</option>
                        <option value="2027">2027</option>
                    </select>
                </div>
            </div>
            <div class="card-body">
                <div dir="ltr">
                    <div id="chart-dashboard" class="apex-charts"></div>
                </div>
            </div>
            <!-- end card body-->
        </div>
        <!-- end card -->
    </div>
</div>


<div class="row">
    <div class="col-md-6 col-xl-3">
        <div class="card">
            <div class="card-body">
                <div class="tilebox-one">
                    <i class="ri-group-line float-end"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0 text-truncate mt-0 d-flex align-items-center ">
                    {{ __('Total Users')}}
                    <a href="{{ url('users') }}" class="d-flex align-items-center justify-content-center fs-4 ms-1 bg-primary-lighten badge text-primary rounded-circle w-h-30">
                        <i class="uil-link-h"></i>
                    </a>
                </h5>
                <h3 class="mb-0">{{ $counts['users'] }}</h3>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card">
            <div class="card-body">
                <div class="tilebox-one">
                    <i class="ri-apps-2-line float-end"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0 text-truncate mt-0 d-flex align-items-center ">
                    {{ __('Total Categories')}}
                    <a href="{{ url('categories') }}" class="d-flex align-items-center justify-content-center fs-4 ms-1 bg-primary-lighten badge text-primary rounded-circle w-h-30">
                        <i class="uil-link-h"></i>
                    </a>
                </h5>
                <h3 class="mb-0">{{ $counts['categories'] }}</h3>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card">
            <div class="card-body">
                <div class="tilebox-one">
                    <i class="ri-video-line float-end"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0 text-truncate mt-0 d-flex align-items-center ">
                    {{ __('Total Dramas')}}
                    <a href="{{ url('dramas') }}" class="d-flex align-items-center justify-content-center fs-4 ms-1 bg-primary-lighten badge text-primary rounded-circle w-h-30">
                        <i class="uil-link-h"></i>
                    </a>
                </h5>
                <h3 class="mb-0">{{ $counts['drama'] }}</h3>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card">
            <div class="card-body">
                <div class="tilebox-one">
                    <i class="ri-movie-2-line float-end"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0 text-truncate mt-0 d-flex align-items-center ">
                    {{ __('Total Episodes')}}
                    <a href="{{ url('episodes') }}" class="d-flex align-items-center justify-content-center fs-4 ms-1 bg-primary-lighten badge text-primary rounded-circle w-h-30">
                        <i class="uil-link-h"></i>
                    </a>
                </h5>
                <h3 class="mb-0">{{ $counts['episodes'] }}</h3>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card">
            <div class="card-body">
                <div class="tilebox-one">
                    <i class="ri-fire-line float-end"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0 text-truncate mt-0 d-flex align-items-center ">
                    {{ __('Total Trendings')}}
                    <a href="{{ url('trending') }}" class="d-flex align-items-center justify-content-center fs-4 ms-1 bg-primary-lighten badge text-primary rounded-circle w-h-30">
                        <i class="uil-link-h"></i>
                    </a>
                </h5>
                <h3 class="mb-0">{{ $counts['trending'] }}</h3>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card">
            <div class="card-body">
                <div class="tilebox-one">
                    <i class="ri-notification-4-line float-end"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0 text-truncate mt-0 d-flex align-items-center ">
                    {{ __('Total Notifications')}}
                    <a href="{{ url('notifications') }}" class="d-flex align-items-center justify-content-center fs-4 ms-1 bg-primary-lighten badge text-primary rounded-circle w-h-30">
                        <i class="uil-link-h"></i>
                    </a>
                </h5>
                <h3 class="mb-0">{{ $counts['notifications'] }}</h3>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card">
            <div class="card-body">
                <div class="tilebox-one">
                    <i class="ri-alert-line float-end"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0 text-truncate mt-0 d-flex align-items-center ">
                    {{ __('Total Reports')}}
                    <a href="{{ url('reports') }}" class="d-flex align-items-center justify-content-center fs-4 ms-1 bg-primary-lighten badge text-primary rounded-circle w-h-30">
                        <i class="uil-link-h"></i>
                    </a>
                </h5>
                <h3 class="mb-0">{{ $counts['reports'] }}</h3>
            </div>
        </div>
    </div>
    <div class="col-md-6 col-xl-3">
        <div class="card">
        <div class="card-body">
                <div class="tilebox-one">
                    <i class="ri-copper-coin-line float-end"></i>
                </div>
                <h5 class="text-muted fw-normal mt-0 text-truncate mt-0 d-flex align-items-center ">
                    {{ __('Total Coin Packs')}}
                    <a href="{{ url('coinPacks') }}" class="d-flex align-items-center justify-content-center fs-4 ms-1 bg-primary-lighten badge text-primary rounded-circle w-h-30">
                        <i class="uil-link-h"></i>
                    </a>
                </h5>
                <h3 class="mb-0">{{ $counts['coinPacks'] }}</h3>
            </div>
        </div>
    </div>
</div>
@endsection