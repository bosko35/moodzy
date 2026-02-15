import 'package:cine_reel/common/api_services/drama_service.dart';
import 'package:cine_reel/common/api_services/episode_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:get/get.dart';

class SavedSectionController extends BaseController {
  Rx<SavedFetchType> selectedSavedFetchType = SavedFetchType.drama.obs;
  RxList<Drama> savedDramas = RxList();
  RxList<Episode> savedEpisodes = RxList();

  @override
  void onInit() {
    startLoading(showLoader: false);
    super.onInit();
  }

  @override
  void onReady() async {
    await fetchDramas(shouldRefresh: true);
    await fetchEpisodes(shouldRefresh: true);
    stopLoading();
    super.onReady();
  }

  Future<void> fetchDramas({bool shouldRefresh = true}) async {
    var dramas = (await DramaService.shared.fetchSavedDramas(start: shouldRefresh ? 0 : savedDramas.length)).data;

    if (dramas != null) {
      if (shouldRefresh) {
        savedDramas.clear();
      }
      savedDramas.addAll(dramas);
    }
  }

  Future<void> fetchEpisodes({bool shouldRefresh = true}) async {
    var dramas = (await EpisodeService.shared.fetchSavedEpisodes(start: shouldRefresh ? 0 : savedEpisodes.length)).data;

    if (dramas != null) {
      if (shouldRefresh) {
        savedEpisodes.clear();
      }
      savedEpisodes.addAll(dramas);
    }
  }
}

enum SavedFetchType { drama, episodes }
