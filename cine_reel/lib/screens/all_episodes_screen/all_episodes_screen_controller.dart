import 'package:cine_reel/common/api_services/episode_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:get/get.dart';

class AllEpisodesScreenController extends BaseController {
  Drama? drama;
  RxList<Episode> episodes = <Episode>[].obs;

  AllEpisodesScreenController(this.drama, Episode? episode) {
    if (episode != null) {
      episodes.value = [episode];
    }
  }

  @override
  void onReady() {
    fetchDramaEpisodes();
    super.onReady();
  }

  void fetchDramaEpisodes() async {
    startLoading(showLoader: false);
    var data = (await EpisodeService.shared.fetchDramaEpisodes(dramaId: drama?.id ?? 0)).data;
    if (data != null) {
      Loggers.success(data.episodes?.length);
      drama = data;
      episodes.value = data.episodes ?? [];
    }
    stopLoading();
  }
}
