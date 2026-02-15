import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/drama_category.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/dramas_model.dart';
import 'package:cine_reel/models/home_page_model.dart';
import 'package:cine_reel/models/search_page_model.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/params.dart';
import 'package:cine_reel/utilities/web_service.dart';

import 'api_service.dart';

class DramaService {
  static var shared = DramaService();

  Future<HomePageModel> fetchHomePageData() {
    return ApiService.shared.call(
      url: WebService.drama.fetchHomePageData,
      param: {Params.userId: SessionManager.shared.getUserId()},
      fromJson: HomePageModel.fromJson,
    );
  }

  Future<SearchPageModel> fetchSearchPageData() {
    return ApiService.shared.call(
      url: WebService.drama.fetchSearchPage,
      param: {Params.userId: SessionManager.shared.getUserId()},
      fromJson: SearchPageModel.fromJson,
    );
  }

  Future<DramasModel> searchDrama({required String keyword, required int start}) {
    return ApiService.shared.call(
      url: WebService.drama.searchDrama,
      param: {Params.keyword: keyword, Params.start: start, Params.limit: Limits.pagination},
      fromJson: DramasModel.fromJson,
    );
  }

  Future<DramasModel> fetchDramasByCategory({required DramaCategory category, required int start}) {
    return ApiService.shared.call(
      url: WebService.drama.fetchDramaByCategoryId,
      param: {Params.start: start, Params.limit: Limits.pagination, Params.categoryId: category.id},
      fromJson: DramasModel.fromJson,
    );
  }

  Future<DramaModel> fetchDramaDetails({required int dramaId}) {
    return ApiService.shared.call(
      url: WebService.drama.fetchDramaDetail,
      param: {Params.dramaId: dramaId, Params.userId: SessionManager.shared.getUserId()},
      fromJson: DramaModel.fromJson,
    );
  }

  Future<DramasModel> fetchSavedDramas({required int start}) {
    return ApiService.shared.call(
      url: WebService.drama.fetchSavedDrama,
      param: {Params.start: start, Params.limit: Limits.pagination, Params.userId: SessionManager.shared.getUserId()},
      fromJson: DramasModel.fromJson,
    );
  }

  Future<DramaModel> fetchDramaByEpisodeId({required int episodeId}) {
    return ApiService.shared.call(
      url: WebService.drama.fetchDramaByEpisodeId,
      param: {Params.episodeId: episodeId, Params.userId: SessionManager.shared.getUserId()},
      fromJson: DramaModel.fromJson,
    );
  }
}
