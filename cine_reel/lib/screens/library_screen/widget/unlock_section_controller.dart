import 'package:cine_reel/common/api_services/episode_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:get/get.dart';

class UnlockSectionController extends BaseController {
  RxList<Episode> unlockedEpisodes = RxList();

  @override
  void onInit() {
    startLoading(showLoader: false);
    super.onInit();
  }

  @override
  void onReady() async {
    await fetchUnlockedEpisodes(shouldRefresh: true);
    stopLoading();
    super.onReady();
  }

  Future<void> fetchUnlockedEpisodes({bool shouldRefresh = true}) async {
    var dramas = (await EpisodeService.shared.fetchUnlockedEpisodes(
      start: shouldRefresh ? 0 : unlockedEpisodes.length,
    )).data;

    if (dramas != null) {
      if (shouldRefresh) {
        unlockedEpisodes.clear();
      }
      unlockedEpisodes.addAll(dramas);
    }
  }
}
