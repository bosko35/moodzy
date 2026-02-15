import 'package:cine_reel/common/api_services/continue_watching_service.dart';
import 'package:cine_reel/common/api_services/drama_service.dart';
import 'package:cine_reel/common/api_services/episode_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/models/continue_watching_episode.dart';
import 'package:cine_reel/models/drama_category.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/models/home_page_model.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreenController extends BaseController {
  RxInt selectedPageIndex = 0.obs;
  RxDouble scrollOffest = 0.0.obs;
  RxList<Drama> featuredDramas = <Drama>[].obs;
  RxList<Drama> trendingDramas = <Drama>[].obs;
  RxList<Drama> newReleaseDramas = <Drama>[].obs;
  RxList<DramaCategory> categories = <DramaCategory>[].obs;

  RxList<ContinueWatchingEpisode> continueWatchingEpisodes = <ContinueWatchingEpisode>[].obs;

  ScrollController scrollController = ScrollController();

  bool get shouldShowLoaded {
    return featuredDramas.isEmpty &&
        trendingDramas.isEmpty &&
        newReleaseDramas.isEmpty &&
        categories.isEmpty &&
        isLoading.value;
  }

  @override
  void onInit() {
    scrollController.addListener(() {
      scrollOffest.value = scrollController.offset;
    });
    super.onInit();

    _loadEpisodes();

    ContinueWatchingService.listenContinueWatching((value) {
      continueWatchingEpisodes.value = value;
    });
  }

  @override
  void onReady() {
    fetchHomePageData();
    super.onReady();
  }

  Future<void> _loadEpisodes() async {
    continueWatchingEpisodes = (await ContinueWatchingService.getEpisodes()).obs;
  }

  void onTapContinueEpisodeCard(ContinueWatchingEpisode episode) async {
    startLoading();
    var drama = (await EpisodeService.shared.fetchDramaEpisodes(dramaId: episode.drama?.id ?? 0)).data;
    var episodes = drama?.episodes ?? [];
    stopLoading();
    Get.to(
      ReelsScreen(
        episodes: episodes.obs,
        drama: drama,
        position: (episode.episode!.episodeNumber! - 1).obs,
        pageType: ReelPageType.continueWatching,
        isLoading: isLoading,
      ),
    );
  }

  void fetchHomePageData() async {
    startLoading(showLoader: false);
    HomePageData? data = (await DramaService.shared.fetchHomePageData()).data;
    if (data != null) {
      featuredDramas.value = data.featured ?? [];
      trendingDramas.value = data.trendingDrama ?? [];
      newReleaseDramas.value = data.newReleasedDrama ?? [];
      categories.value = data.randomCategoryDrama ?? [];
    }
    stopLoading();
  }

  void onPageIndexChange(int index) {
    selectedPageIndex.value = index;
  }
}
