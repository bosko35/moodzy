@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/settings.js') }}"></script>
<!-- Quill Editor js -->
<script src="{{ asset('assets/vendor/quill/quill.js')}}"></script>

<script>
    // Add new SHA field
    $("#addSha").on("click", function() {
        let field = `
            <div class="input-group mb-2 sha-field">
                <input type="text" class="form-control sha-input" name="sha_256[]" placeholder="Enter SHA 256">
                <button type="button" class="btn btn-danger remove-sha">-</button>
            </div>`;
        $("#shaContainer").append(field);
    });

    // Remove SHA field
    $(document).on("click", ".remove-sha", function() {
        $(this).closest(".sha-field").remove();
    });

    $(document).ready(function() {
        $("#checkValidationOfApple").on("click", function() {
            let baseUrl = "https://app-site-association.cdn-apple.com/a/v1/baseUrl";

            let appUrl = "{{ config('app.url') }}"; // Example: https://cinereel.retrytech.site/
            // Remove trailing slash
            let domainOnly = appUrl.replace(/^https?:\/\//, '').replace(/\/$/, '');

            let newUrl = baseUrl.replace("baseUrl", domainOnly);

            window.open(newUrl, "_blank");
        });

        $("#checkValidationOfAndroid").on("click", function() {
            let baseUrl = "https://digitalassetlinks.googleapis.com/v1/statements:list?source.web.site=baseUrl&relation=delegate_permission/common.handle_all_urls";

            let appUrl = "{{ config('app.url') }}"; // Example: https://cinereel.retrytech.site/
            // Remove trailing slash
            let cleanUrl = appUrl.replace(/\/$/, '');

            let newUrl = baseUrl.replace("baseUrl", cleanUrl);

            window.open(newUrl, "_blank");
        });
    });
</script>
@endsection

@section('content')
<div class="row">
    <div class="col-lg-2 mb-2 mb-sm-0">
        <div class="card sticky-top" style="top: 99px;">
            <div class="card-body p-2">
                <div class="nav flex-column nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                    <a class="main-nav-link nav-link first-nav-link" id="v-pills-app-setting-tab" data-bs-toggle="pill" href="#v-pills-app-setting" role="tab" aria-controls="v-pills-setting" aria-selected="true">
                        <span>{{ __('App Settings')}}</span>
                    </a>
                    <a class="main-nav-link nav-link" id="v-pills-admob-tab" data-bs-toggle="pill" href="#v-pills-admob" role="tab" aria-controls="v-pills-admob" aria-selected="true">
                        <span>{{ __('Admob')}}</span>
                    </a>
                    <a class="main-nav-link nav-link" id="v-pills-deeplinking-tab" data-bs-toggle="pill" href="#v-pills-deeplinking" role="tab" aria-controls="v-pills-deeplinking" aria-selected="true">
                        <span>{{ __('Deep Linking')}}</span>
                    </a>
                    <hr>
                    <a class="main-nav-link nav-link" id="v-pills-admin-setting-tab" data-bs-toggle="pill" href="#v-pills-admin-setting" role="tab" aria-controls="v-pills-setting" aria-selected="true">
                        <span>{{ __('Admin Settings')}}</span>
                    </a>
                    <hr>
                    <a class="main-nav-link nav-link" id="v-pills-web-setting-tab" data-bs-toggle="pill" href="#v-pills-web-setting" role="tab" aria-controls="v-pills-setting" aria-selected="true">
                        <span>{{ __('Web Version Settings')}}</span>
                    </a>
                    <hr>
                    <a class="main-nav-link nav-link" id="v-pills-privacy-policy-tab" data-bs-toggle="pill" href="#v-pills-privacy-policy" role="tab" aria-controls="v-pills-privacy-policy" aria-selected="false">
                        <span>{{ __('Privacy Policy')}}</span>
                    </a>
                    <a class="main-nav-link nav-link" id="v-pills-terms-tab" data-bs-toggle="pill" href="#v-pills-terms" role="tab" aria-controls="v-pills-terms" aria-selected="false">
                        <span>{{ __('Terms Of Use')}}</span>
                    </a>
                </div>
            </div>
        </div>
    </div>
    <div class="col-lg-10">
        <div class="tab-content" id="v-pills-tabContent">
            <div class="first-tab-pane tab-pane fade" id="v-pills-app-setting" role="tabpanel" aria-labelledby="v-pills-app-setting-tab">
                <div class="card">
                    <div class="card-header border-bottom">
                        <h5 class="m-0">{{ __('App Settings')}}</h5>
                    </div>
                    <div class="card-body">
                        <div class="nav nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                            <a class="sub-nav-link nav-link" id="v-pills-onboarding-tab" data-bs-toggle="pill" href="#v-pills-onboarding" role="tab" aria-controls="v-pills-onboarding" aria-selected="false">
                                <span>{{ __('Onboarding')}}</span>
                            </a>
                            <a class="sub-nav-link nav-link" id="v-pills-report-reason-tab" data-bs-toggle="pill" href="#v-pills-report-reason" role="tab" aria-controls="v-pills-report-reason" aria-selected="false">
                                <span>{{ __('Report Reasons')}}</span>
                            </a>
                            <a class="sub-nav-link nav-link active" id="v-pills-general-settings-tab" data-bs-toggle="pill" href="#v-pills-general-settings" role="tab" aria-controls="v-pills-general-settings" aria-selected="false">
                                <span>{{ __('General Settings')}}</span>
                            </a>
                        </div>
                        <hr>
                        <div class="tab-content" id="v-pills-tabContents">
                            <div class="tab-pane fade" id="v-pills-onboarding" role="tabpanel" aria-labelledby="v-pills-onboarding-tab">
                                <div class="d-flex align-items-center justify-content-end mb-2">
                                    <button data-bs-toggle="modal" data-bs-target="#addOnboardingModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Add Onboarding')}}</button>
                                </div>
                                <div class="table-responsive">
                                    <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="onboardingTable">
                                        <thead class="table-light">
                                            <tr>
                                                <th style="width: 25px;text-align: center;">{{ __('Sortable')}}</th>
                                                <th>{{ __('Position')}}</th>
                                                <th>{{ __('Onboarding')}}</th>
                                                <th class="text-end">{{ __('Action')}}</th>
                                            </tr>
                                        </thead>
                                    </table>
                                </div>
                            </div>
                            <div class="tab-pane fade show active" id="v-pills-general-settings" role="tabpanel" aria-labelledby="v-pills-general-settings">
                                <form id="generalSettingsForm" method="POST">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="watch_ad_to_get_coins" class="form-label">{{ __('Watch Ad To Get Coins')}}</label>
                                                <input type="text" class="form-control" id="watch_ad_to_get_coins" name="watch_ad_to_get_coins" value="{{$setting->watch_ad_to_get_coins}}">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="watch_ad_per_day" class="form-label">{{ __('Watch Ad Per Day')}}</label>
                                                <p class="text-muted font-13">
                                                    0 = No Ads | -1 = infinity Ads</code>
                                                </p>
                                                <input type="text" class="form-control" id="watch_ad_per_day" name="watch_ad_per_day" value="{{$setting->watch_ad_per_day}}">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="support_email" class="form-label">{{ __('Support Email')}}</label>
                                                <input type="email" class="form-control" id="support_email" name="support_email" value="{{$setting->support_email}}">
                                            </div>
                                        </div>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="login_bg_image" class="form-label">{{ __('Login Background Image')}}</label>
                                                <input type="file" id="login_bg_image" name="login_bg_image" class="form-control" accept="image/*" onchange="previewImage(event, 'loginBgPreview')">
                                                <img id="loginBgPreview" class="mt-2 border object-fit-contain" width="80" height="80" src="{{ asset('assets/img/login_bg_image.png') }}" alt="loginBg">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label class="form-label">{{ __('Subscription View Frequency')}}</label>
                                                <div>
                                                    <div class="form-check">
                                                        <input class="form-check-input" type="radio" name="subscription_view_frequency" id="freqNever" value="never"
                                                            {{ $setting->subscription_view_frequency == 'never' ? 'checked' : '' }}>
                                                        <label class="form-check-label" for="freqNever">Never</label>
                                                    </div>
                                                    <div class="form-check">
                                                        <input class="form-check-input" type="radio" name="subscription_view_frequency" id="freqOnce" value="once"
                                                            {{ $setting->subscription_view_frequency == 'once' ? 'checked' : '' }}>
                                                        <label class="form-check-label" for="freqOnce">Once</label>
                                                    </div>
                                                    <div class="form-check">
                                                        <input class="form-check-input" type="radio" name="subscription_view_frequency" id="freqEvery" value="everytime"
                                                            {{ $setting->subscription_view_frequency == 'everytime' ? 'checked' : '' }}>
                                                        <label class="form-check-label" for="freqEvery">Every Time</label>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <hr>
                                    <button type="submit" class="btn btn-primary">
                                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                        {{ __('Save')}}
                                    </button>
                                </form>
                            </div>
                            <div class="tab-pane fade" id="v-pills-report-reason" role="tabpanel" aria-labelledby="v-pills-report-reason-tab">
                                <div class="d-flex align-items-center justify-content-end mb-2">
                                    <button data-bs-toggle="modal" data-bs-target="#addReportReasonModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Add Report Reason')}}</button>
                                </div>
                                <div class="table-responsive">
                                    <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="reportReasonTable">
                                        <thead class="table-light">
                                            <tr>
                                                <th width="100%">{{ __('Title')}}</th>
                                                <th class="text-end">{{ __('Action')}}</th>
                                            </tr>
                                        </thead>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="tab-pane fade" id="v-pills-admob" role="tabpanel" aria-labelledby="v-pills-admob-tab">
                <div class="card">
                    <div class="card-header border-bottom">
                        <h5 class="m-0">{{ __('Admob')}}</h5>
                    </div>
                    <div class="card-body">
                        <form id="admobForm" method="POST">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-body">
                                            <div class="d-flex align-items-center">
                                                <h4 class="m-0 me-2">{{ __('Android')}}</h4>
                                                <div class="switch d-flex justify-content-start align-items-center me-1">
                                                    <input type="checkbox" id="admob-android" class="admobStatusToggle" data-platform="Android"
                                                        name="admob_android_status" data-switch="none"
                                                        {{ $setting->admob_android_status == 1 ? 'checked' : '' }} />
                                                    <label for="admob-android"></label>
                                                </div>
                                            </div>
                                            <hr>
                                            <div class="mb-3">
                                                <label for="banner_id_android" class="form-label">{{ __('Banner Id')}}</label>
                                                <input class="form-control" type="text" name="banner_id_android" placeholder="Enter ID" required="" value="{{ $setting->banner_id_android }}">
                                            </div>
                                            <div class="mb-3">
                                                <label for="interstitial_id_android" class="form-label">{{ __('Interstitial Id')}}</label>
                                                <input class="form-control" type="text" name="interstitial_id_android" placeholder="Enter ID" required="" value="{{ $setting->interstitial_id_android }}">
                                            </div>
                                            <div class="mb-3">
                                                <label for="rewarded_id_android" class="form-label">{{ __('Rewarded Id')}}</label>
                                                <input class="form-control" type="text" name="rewarded_id_android" placeholder="Enter ID" required="" value="{{ $setting->rewarded_id_android }}">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="card">
                                        <div class="card-body">
                                            <div class="d-flex align-items-center">
                                                <h4 class="m-0 me-2">{{ __('iOS')}}</h4>
                                                <div class="switch d-flex justify-content-start align-items-center me-1">
                                                    <input type="checkbox" id="admob-ios" class="admobStatusToggle" data-platform="Ios"
                                                        name="admob_ios_status" data-switch="none"
                                                        {{ $setting->admob_ios_status == 1 ? 'checked' : '' }} />
                                                    <label for="admob-ios"></label>
                                                </div>
                                            </div>
                                            <hr>
                                            <div class="mb-3">
                                                <label for="banner_id_ios" class="form-label">{{ __('Banner Id')}}</label>
                                                <input class="form-control" type="text" name="banner_id_ios" placeholder="Enter ID" required="" value="{{ $setting->banner_id_ios }}">
                                            </div>
                                            <div class="mb-3">
                                                <label for="interstitial_id_ios" class="form-label">{{ __('Interstitial Id')}}</label>
                                                <input class="form-control" type="text" name="interstitial_id_ios" placeholder="Enter ID" required="" value="{{ $setting->interstitial_id_ios }}">
                                            </div>
                                            <div class="mb-3">
                                                <label for="rewarded_id_ios" class="form-label">{{ __('Rewarded Id')}}</label>
                                                <input class="form-control" type="text" name="rewarded_id_ios" placeholder="Enter ID" required="" value="{{ $setting->rewarded_id_ios }}">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <button type="submit" class="btn btn-primary">
                                <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                {{ __('Save')}}
                            </button>
                        </form>
                    </div>
                </div>
            </div>
            <div class="tab-pane fade" id="v-pills-privacy-policy" role="tabpanel" aria-labelledby="v-pills-privacy-policy-tab">
                <div class="card">
                    <div class="card-header border-bottom d-flex align-items-center justify-content-between">
                        <h5 class="m-0">{{ __('Privacy Policy')}}</h5>
                        <a href="{{ url('privacy_policy')}}" target="_blank" class="btn btn-primary rounded-5">{{ __('View')}}</a>
                    </div>
                    <div class="card-body">
                        <form id="privacyPolicyForm" method="POST">
                            <div id="privacyEditor">{!! $setting->privacy_policy !!}</div>
                            <br>
                            <button type="submit" class="btn btn-primary">
                                <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                {{ __('Save')}}
                            </button>
                        </form>
                    </div>
                </div>
            </div>
            <div class="tab-pane fade" id="v-pills-terms" role="tabpanel" aria-labelledby="v-pills-terms-tab">
                <div class="card">
                    <div class="card-header border-bottom d-flex align-items-center justify-content-between">
                        <h5 class="m-0">{{ __('Terms Of Use')}}</h5>
                        <a href="{{ url('terms_of_use')}}" target="_blank" class="btn btn-primary rounded-5">{{ __('View')}}</a>
                    </div>
                    <div class="card-body">
                        <form id="termsOfUsesForm" method="POST">
                            <div id="termsOfUsesEditor">{!! $setting->terms_of_use !!}</div>
                            <br>
                            <button type="submit" class="btn btn-primary">
                                <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                {{ __('Save')}}
                            </button>
                        </form>
                    </div>
                </div>
            </div>
            <div class="tab-pane fade" id="v-pills-admin-setting" role="tabpanel" aria-labelledby="v-pills-admin-setting-tab">
                <div class="card">
                    <div class="card-header border-bottom">
                        <h5 class="m-0">{{ __('Admin Settings')}}</h5>
                    </div>
                    <div class="card-body">
                        <div class="nav nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                            <a class="sub-nav-link nav-link active" id="v-pills-admin-tab" data-bs-toggle="pill" href="#v-pills-admin" role="tab" aria-controls="v-pills-admin" aria-selected="false">
                                <span>{{ __('Admin Settings')}}</span>
                            </a>
                            <a class="sub-nav-link nav-link" id="v-pills-password-tab" data-bs-toggle="pill" href="#v-pills-password" role="tab" aria-controls="v-pills-password" aria-selected="false">
                                <span>{{ __('Password')}}</span>
                            </a>
                        </div>
                        <hr>
                        <div class="tab-content" id="v-pills-tabContents-admin">
                            <div class="tab-pane fade show active" id="v-pills-admin" role="tabpanel" aria-labelledby="v-pills-admin-tab">
                                <form id="brandSettingForm" method="POST">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="title" class="form-label">{{ __('Title')}}</label>
                                                <input type="text" class="form-control" id="app_name" name="app_name" placeholder="Enter title" value="{{$setting->app_name}}">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="episode_unlock" class="form-label">{{ __('Default Unlock Episode Coins')}}</label>
                                                <input type="text" class="form-control" id="episode_unlock" name="episode_unlock_price" value="{{$setting->episode_unlock_price}}">
                                            </div>
                                        </div>
                                    </div>
                                    <hr>
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="favicon" class="form-label">{{ __('Favicon')}}</label>
                                                <input type="file" id="favicon" name="favicon" class="form-control" accept="image/*" onchange="previewImage(event, 'faviconPreview')">
                                                <img id="faviconPreview" class="mt-2 border object-fit-contain" width="80" height="80" src="{{ asset('assets/img/favicon.png') }}" alt="favicon">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="logo_dark" class="form-label">{{ __('Logo Dark')}}</label>
                                                <input type="file" id="logo_dark" name="logo_dark" class="form-control" accept="image/*" onchange="previewImage(event, 'logoDarkPreview')">
                                                <img id="logoDarkPreview" class="mt-2 border object-fit-contain p-2" width="150" height="80" src="{{ asset('assets/img/logo-dark.png') }}" alt="logo-dark">
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="mb-1">
                                                <label for="logo_light" class="form-label">{{ __('Logo Light')}}</label>
                                                <input type="file" id="logo_light" name="logo_light" class="form-control" accept="image/*" onchange="previewImage(event, 'logoLightPreview')">
                                                <img id="logoLightPreview" class="mt-2 border object-fit-contain p-2 bg-dark" width="150" height="80" src="{{ asset('assets/img/logo.png') }}" alt="log">
                                            </div>
                                        </div>
                                    </div>
                                    <hr>
                                    <button type="submit" class="btn btn-primary">
                                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                        {{ __('Save')}}
                                    </button>
                                </form>
                            </div>
                            <div class="tab-pane fade" id="v-pills-password" role="tabpanel" aria-labelledby="v-pills-password-tab">
                                <form id="changePasswordForm" method="POST">
                                    <div class="row">
                                        <div class="col-md-4">
                                            <div class="mb-3">
                                                <label for="password" class="form-label">{{ __('Old Password')}}</label>
                                                <div class="input-group input-group-merge">
                                                    <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password">
                                                    <div class="input-group-text" data-password="false">
                                                        <span class="password-eye"></span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="mb-3">
                                                <label for="password" class="form-label">{{ __('New Password')}}</label>
                                                <div class="input-group input-group-merge">
                                                    <input type="password" id="new_password" name="new_password" class="form-control" placeholder="Enter your password">
                                                    <div class="input-group-text" data-password="false">
                                                        <span class="password-eye"></span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <button type="submit" class="btn btn-primary">
                                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                        {{ __('Save')}}
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="tab-pane fade" id="v-pills-web-setting" role="tabpanel" aria-labelledby="v-pills-web-setting-tab">
                <div class="card">
                    <div class="card-header border-bottom">
                        <h5 class="m-0">{{ __('Web Settings')}}</h5>
                    </div>
                    <div class="card-body">
                        <form id="webSettingForm" method="POST">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="mb-1">
                                        <label for="appOverviewImageInput" class="form-label">{{ __('App Overview Image In download Page')}}</label>
                                        <input type="file" id="appOverviewImageInput" name="appOverviewImage" class="form-control" accept="image/*" onchange="previewImage(event, 'appOverviewImage')">
                                        <img id="appOverviewImage" class="mt-2 border object-fit-contain" width="80" height="140" src="{{ asset('assets/img/download-app-ss.png') }}" alt="favicon">
                                    </div>
                                </div>
                            </div>
                            <hr>

                            <button type="submit" class="btn btn-primary">
                                <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                {{ __('Save')}}
                            </button>
                        </form>
                    </div>
                </div>
            </div>
            <div class="tab-pane fade" id="v-pills-deeplinking" role="tabpanel" aria-labelledby="v-pills-deeplinking-tab">
                <div class="card">
                    <div class="card-header border-bottom">
                        <h5 class="m-0">{{ __('Deep Linking')}}</h5>
                    </div>
                    <div class="card-body">
                        <form id="deepLinkingForm" method="POST">
                            <div class="row">
                                <div class="col-md-4">
                                    <div class="mb-1">
                                        <label for="uri_scheme" class="form-label">{{ __('URI Scheme')}}
                                            <button type="button" class="btn btn-secondary p-0 tooltip-icon" data-bs-trigger="focus" data-bs-toggle="popover" data-bs-title="How to make a Scheme" data-bs-content="Use your app name in lowercase with no spaces or special characters (e.g., shortzz, cinereel, myapp2025).">
                                                ?
                                            </button>
                                        </label>
                                        <input type="text" class="form-control" id="uri_scheme" name="uri_scheme" value="{{ $setting->uri_scheme }}">
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="mb-1">
                                        <label for="play_store_download_link" class="form-label">{{ __('Play Store Download Link')}}</label>
                                        <input type="text" class="form-control" id="play_store_download_link" name="play_store_download_link" value="{{$setting->play_store_download_link}}">
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="mb-1">
                                        <label for="app_store_download_link" class="form-label">{{ __('App Store Download Link')}}</label>
                                        <input type="text" class="form-control" id="app_store_download_link" name="app_store_download_link" value="{{$setting->app_store_download_link}}">
                                    </div>
                                </div>
                            </div>
                            <hr>
                            <button type="submit" class="btn btn-primary">
                                <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                {{ __('Save')}}
                            </button>
                        </form>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header border-bottom">
                                <h5 class="m-0">{{ __('Android')}}</h5>
                            </div>
                            <div class="card-body">
                                <form id="androidDeepLinkingForm" method="POST">
                                    <div class="row">
                                        <div class="mb-3">
                                            <label for="package_name" class="form-label">
                                                {{ __('Package Name')}}
                                                <a href="https://docs.retrytech.com/find_package_name_android" target="_blank" type="button" class="btn btn-secondary p-0 tooltip-icon">
                                                    ?
                                                </a>
                                            </label>
                                            <input type="text" class="form-control" id="package_name" name="package_name" value="{{ $packageName }}">
                                        </div>
                                        <div class="mb-3">
                                            <label class="form-label">{{ __('SHA 256 Keys') }}
                                                <a href="https://docs.retrytech.com/how_to_get_sha1_key" target="_blank" type="button" class="btn btn-secondary p-0 tooltip-icon">
                                                    ?
                                                </a>

                                            </label>
                                            <div id="shaContainer">
                                                @if(!empty($sha256))
                                                @foreach(explode(',', $sha256) as $sha)
                                                <div class="input-group mb-2 sha-field">
                                                    <input type="text" class="form-control sha-input" name="sha_256[]" value="{{ trim($sha) }}">
                                                    <button type="button" class="btn btn-danger remove-sha">-</button>
                                                </div>
                                                @endforeach
                                                @else
                                                <div class="input-group mb-2 sha-field">
                                                    <input type="text" class="form-control sha-input" name="sha_256[]" placeholder="Enter SHA 256">
                                                    <button type="button" class="btn btn-danger remove-sha">-</button>
                                                </div>
                                                @endif
                                            </div>
                                            <button type="button" class="btn btn-sm btn-success mt-1" id="addSha">+ Add SHA</button>
                                        </div>
                                    </div>
                                    <hr>
                                    <button type="submit" class="btn btn-primary">
                                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                        {{ __('Save')}}
                                    </button>
                                    <button type="button" id="checkValidationOfAndroid" class="btn btn-success">
                                        {{ __('Check Validation') }}
                                    </button>

                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="card">
                            <div class="card-header border-bottom">
                                <h5 class="m-0">{{ __('iOS')}}</h5>
                            </div>
                            <div class="card-body">
                                <form id="iOSDeepLinkingForm" method="POST">
                                    <div class="row">
                                        <div class="mb-3">
                                            <label for="package_name_ios" class="form-label">{{ __('Bundle Id / Package Name')}}
                                                <a href="https://docs.retrytech.com/find_bundle_id_ios" target="_blank" type="button" class="btn btn-secondary p-0 tooltip-icon">
                                                    ?
                                                </a>

                                            </label>
                                            <input type="text" class="form-control" id="package_name_ios" name="package_name" value="{{ $iosPackageName }}" required>
                                        </div>
                                        <div class="mb-3">
                                            <label for="team_id" class="form-label">{{ __('Team Id')}}
                                                <a href="https://docs.retrytech.com/find_team_id" target="_blank" type="button" class="btn btn-secondary p-0 tooltip-icon">
                                                    ?
                                                </a>
                                            </label>
                                            <input type="text" class="form-control" id="team_id" name="team_id" value="{{ $iosTeamId }}" required>
                                        </div>
                                    </div>
                                    <hr>
                                    <button type="submit" class="btn btn-primary">
                                        <span class="spinner-border spinner-border-sm me-1 spinner hide" role="status" aria-hidden="true"></span>
                                        {{ __('Save')}}
                                    </button>

                                    <button type="button" id="checkValidationOfApple" class="btn btn-success">
                                        {{ __('Check Validation') }}
                                    </button>
                                    <hr>
                                </form>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>

<div id="addReportReasonModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Add Report Reason')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="addReportReasonForm" method="POST">
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="title" class="form-label">{{ __('Title')}}</label>
                        <input class="form-control" type="text" id="title" name="title" required="" maxlength="50">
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

<div id="editReportReasonModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Edit Report Reason')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="editReportReasonForm" method="POST">
                <input type="hidden" name="report_reason_id" id="report_reason_id">
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="title" class="form-label">{{ __('Title')}}</label>
                        <input class="form-control" type="text" id="edit_reason_title" name="title" required="">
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

<div id="addOnboardingModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Add Onboarding Screen')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="addOnboardingForm" method="POST">
                <div class="modal-body">
                    <div class="mb-3">
                        <label for="image" class="form-label">{{ __('Image')}}</label>
                        <input class="form-control" type="file" name="image" required="" accept="image/*">
                    </div>
                    <div class="mb-3">
                        <label for="title" class="form-label">{{ __('Title')}}</label>
                        <input class="form-control" type="text" name="title" required="" maxlength="50">
                    </div>
                    <div class="mb-3">
                        <label for="description" class="form-label">{{ __('Description')}}</label>
                        <textarea class="form-control" name="description" required="" rows="5"></textarea>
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

<div id="editOnboardingModal" class="modal fade" tabindex="-1" role="dialog" aria-labelledby="standard-modalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="standard-modalLabel">{{ __('Edit Onboarding Screen')}}</h4>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-hidden="true"></button>
            </div>
            <form id="editOnboardingForm" method="POST">
                <div class="modal-body">
                    <input type="hidden" id="edit_onboarding_id" name="onboarding_id">
                    <div class="mb-3">
                        <label for="edit_onboarding_image" class="form-label">{{ __('Image')}}</label>
                        <input class="form-control" type="file" id="edit_onboarding_image" name="image" accept="image/*">
                    </div>
                    <div class="mb-3">
                        <label for="edit_onboarding_title" class="form-label">{{ __('Title')}}</label>
                        <input class="form-control" type="text" id="edit_onboarding_title" name="title" maxlength="50">
                    </div>
                    <div class="mb-3">
                        <label for="edit_onboarding_description" class="form-label">{{ __('Description')}}</label>
                        <textarea class="form-control" id="edit_onboarding_description" name="description" rows="5"></textarea>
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

<script>
    function previewImage(event, previewId) {
        const file = event.target.files[0];
        if (file) {
            const reader = new FileReader();
            reader.onload = function(e) {
                document.getElementById(previewId).src = e.target.result;
            };
            reader.readAsDataURL(file);
        }
    }
</script>

@endsection