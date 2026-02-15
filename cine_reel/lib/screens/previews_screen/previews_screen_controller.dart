import 'package:cine_reel/common/api_services/episode_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:get/get.dart';

class PreviewsScreenController extends BaseController {
  RxList<Episode> episodes = RxList([]);

  @override
  void onReady() {
    fetchPreviews();
    super.onReady();
  }

  void fetchPreviews({bool isFromRefresh = true}) async {
    startLoading(showLoader: false);
    var newData = (await EpisodeService.shared.fetchPreviewEpisodes()).data ?? [];
    if (isFromRefresh) {
      episodes.clear();
    }

    episodes.addAll(newData);
    stopLoading();
  }
}
