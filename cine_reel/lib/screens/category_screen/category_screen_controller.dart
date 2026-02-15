import 'package:cine_reel/common/api_services/drama_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/models/drama_category.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:get/get.dart';

class CategoryScreenController extends BaseController {
  final DramaCategory category;
  RxList<Drama> dramas = <Drama>[].obs;

  CategoryScreenController(this.category);

  @override
  void onReady() {
    fetchDramasByCategory();
    super.onReady();
  }

  Future<void> fetchDramasByCategory() async {
    startLoading(showLoader: false);
    List<Drama>? data = (await DramaService.shared.fetchDramasByCategory(
      category: category,
      start: dramas.length,
    )).data;
    if (data != null) {
      dramas.addAll(data);
    }
    stopLoading();
  }
}
