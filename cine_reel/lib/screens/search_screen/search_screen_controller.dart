import 'package:cine_reel/common/api_services/drama_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/my_debouncer.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/search_page_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SearchScreenController extends BaseController {
  RxString searchQuery = ''.obs;
  TextEditingController textEditingController = TextEditingController();
  RxList<Drama> newArrivals = <Drama>[].obs;
  RxList<Drama> searchedDramas = <Drama>[].obs;
  RxList<Drama> hotSearches = <Drama>[].obs;

  @override
  void onReady() {
    fetchSearchPageData();
    super.onReady();
  }

  void fetchSearchPageData() async {
    startLoading();
    SearchPageData? data = (await DramaService.shared.fetchSearchPageData()).data;
    if (data != null) {
      newArrivals.value = data.newArrivals ?? [];
      hotSearches.value = data.hotSearch ?? [];
    }
    stopLoading();
  }

  void searchHotSearch(String query) {
    textEditingController.text = query;
    searchQuery.value = query;
    startLoading(showLoader: false);
    searchDramas(shouldRefresh: true);
  }

  void onSearchChange(String query) {
    searchQuery.value = query;

    if (searchQuery.value.isEmpty) {
      searchedDramas.clear();
      stopLoading();
      return;
    }

    startLoading(showLoader: false);
    MyDebouncer.shared.run(() {
      searchDramas(shouldRefresh: true);
    });
  }

  Future<void> searchDramas({bool shouldRefresh = true}) async {
    var newDramas =
        (await DramaService.shared.searchDrama(
          keyword: searchQuery.value,
          start: shouldRefresh ? 0 : searchedDramas.length,
        )).data ??
        [];
    stopLoading();
    if (shouldRefresh) {
      searchedDramas.value = newDramas;
    } else {
      searchedDramas.addAll(newDramas);
    }

    searchedDramas.refresh();
  }
}
