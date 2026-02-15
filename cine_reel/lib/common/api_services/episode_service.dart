import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/episodes_model.dart';
import 'package:cine_reel/models/status_message_model.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/params.dart';
import 'package:cine_reel/utilities/web_service.dart';

import 'api_service.dart';

class EpisodeService {
  static var shared = EpisodeService();

  Future<EpisodesModel> fetchPreviewEpisodes() {
    return ApiService.shared.call(
      url: WebService.episode.fetchPreviewEpisodes,
      param: {Params.userId: SessionManager.shared.getUserId(), Params.limit: Limits.pagination},
      fromJson: EpisodesModel.fromJson,
    );
  }

  Future<StatusMessageModel> submitReport({
    int? episodeId,
    required String reason,
    required String description,
    required String mail,
  }) {
    return ApiService.shared.call(
      url: WebService.episode.submitEpisodeReport,
      param: {
        Params.userId: SessionManager.shared.getUserId(),
        Params.episodeId: episodeId,
        Params.reason: reason,
        Params.description: description,
        Params.email: mail,
      },
      fromJson: StatusMessageModel.fromJson,
    );
  }

  Future<DramaModel> fetchDramaEpisodes({required int dramaId}) {
    return ApiService.shared.call(
      url: WebService.episode.fetchDramaEpisodes,
      param: {Params.dramaId: dramaId, Params.userId: SessionManager.shared.getUserId()},
      fromJson: DramaModel.fromJson,
    );
  }

  Future<EpisodesModel> fetchSavedEpisodes({required int start}) {
    return ApiService.shared.call(
      url: WebService.episode.fetchSavedEpisodes,
      param: {Params.userId: SessionManager.shared.getUserId(), Params.limit: Limits.pagination, Params.start: start},
      fromJson: EpisodesModel.fromJson,
    );
  }

  Future<EpisodesModel> fetchUnlockedEpisodes({required int start}) {
    return ApiService.shared.call(
      url: WebService.episode.fetchUnlockedEpisodes,
      param: {Params.userId: SessionManager.shared.getUserId(), Params.limit: Limits.pagination, Params.start: start},
      fromJson: EpisodesModel.fromJson,
    );
  }

  Future<StatusMessageModel> unlockEpisodeWithCoin({required int episodeId}) {
    return ApiService.shared.call(
      url: WebService.episode.unlockEpisodeWithCoin,
      param: {Params.episodeId: episodeId, Params.userId: SessionManager.shared.getUserId()},
      fromJson: StatusMessageModel.fromJson,
    );
  }

  Future<EpisodesModel> fetchEpisodesByIds({required String ids}) {
    return ApiService.shared.call(
      url: WebService.episode.fetchEpisodesByIds,
      param: {
        Params.episodeIds: ids,
        Params.userId: SessionManager.shared.getUserId(),
        Params.start: 0,
        Params.limit: Limits.pagination,
      },
      fromJson: EpisodesModel.fromJson,
    );
  }
}
