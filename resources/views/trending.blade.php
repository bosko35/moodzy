@extends('include.app')
@section('script')
<script src="{{ asset('assets/script/trending.js') }}"></script>
@endsection
@section('content')
<div class="card">
    <div class="card-header border-bottom">
        <div class="d-flex align-items-center justify-content-between">
            <h4 class="card-title mb-0">
                {{ __('Trending')}}
            </h4>
            <div class="d-flex align-items-center justify-content-between">
                <button data-bs-toggle="modal" data-bs-target="#selectDramaModal" class="btn inline-flex justify-center capitalize btn-dark dark:bg-slate-800">{{ __('Select Drama')}}</button>
            </div>
        </div>
    </div>
    <div class="card-body">
        <div class="table-responsive">
            <table class="table table-centered table-hover w-100 dt-responsive nowrap mt-3" id="trendingTable">
                <thead class="table-light">
                    <tr>
                        <th style="width: 25px;text-align: center;">{{ __('Sortable')}}</th>
                        <th>{{ __('Position') }}</th>
                        <th class="w-100">{{ __('Drama') }}</th>
                        <th class="text-end">{{ __('Action')}}</th>
                    </tr>
                </thead>
            </table>
        </div>
    </div>
</div> 


<!-- Select Content Modal -->
<div class="modal fade" id="selectDramaModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-xl">
        <div class="modal-content">
            <div class="modal-header">
                <h1 class="modal-title fs-5 fw-semibold" id="exampleModalLabel"> {{ __('Select Drama')}} </h1>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form id="selectDramaForm" method="post">
                <div class="modal-body">
                    <div class="form-group">
                        <input type="text" id="searchInput" onkeyup="searchFunction()" class="form-control" placeholder="{{ __('Search')}}">
                    </div>
                    <hr>
                    <div id="searchData">
                        <div class="row">
                            @foreach($dramas as $drama)
                                <div class="content-li col-lg-2 col-md-4 col-sm-6">
                                    <div class="content-data">
                                        <input type="checkbox" id="content{{$drama->id}}" name="content_id" value="{{$drama->id}}" rel="{{$drama->id}}" class="content_checkbox" />
                                        <label for="content{{$drama->id}}" class="w-100">
                                            <div class="content-image-div border rounded-3 overflow-hidden">
                                                <img class="content-image img-fluid " loading="lazy" src="{{ $getItemBaseUrl . $drama->thumbnail }}" alt="{{ $drama->title }}">
                                            </div>
                                            <p class="mt-1 mb-0"> {{ $drama->title }} </p>
                                        </label>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
   
   function searchFunction() {
        var input, filter, ul, li, a, i, txtValue;
        input = document.getElementById("searchInput");
        filter = input.value.toUpperCase();
        ul = document.getElementById("searchData");
        li = document.getElementsByClassName("content-li");
        for (i = 0; i < li.length; i++) {
            a = li[i].getElementsByTagName("p")[0];
            txtValue = a.textContent || a.innerText;
            if (txtValue.toUpperCase().indexOf(filter) > -1) {
                li[i].style.display = "";
            } else {
                li[i].style.display = "none";
            }
        }
    }
    
</script>

@endsection