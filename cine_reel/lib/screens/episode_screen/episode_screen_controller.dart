import 'package:cine_reel/common/api_services/drama_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:collection/collection.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

class EpisodeScreenController extends BaseController {
  RxList<Episode> episodes = RxList();
  Rx<Drama?> drama = Rx(null);
  RxInt position = 0.obs;
  final int id;

  EpisodeScreenController(this.id);

  @override
  void onReady() {
    fetchEpisodes();
    super.onReady();
  }

  void fetchEpisodes() async {
    startLoading();
    drama.value = (await DramaService.shared.fetchDramaByEpisodeId(episodeId: id)).data;
    var episodes = drama.value?.episodes ?? [];
    position.value = (episodes.firstWhereOrNull((element) => element.id == id)?.episodeNumber ?? 0) - 1;
    stopLoading();
    this.episodes.value = episodes;
  }
}
