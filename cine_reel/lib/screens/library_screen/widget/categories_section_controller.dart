import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/extensions/list_extension.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/drama_category.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoriesSectionController extends BaseController {
  RxString searchQuery = ''.obs;
  TextEditingController textEditingController = TextEditingController();

  RxList<DramaCategory> searchedCategories = RxList<DramaCategory>([]);
  var allCategories = SessionManager.shared.getSettings()?.categories ?? [];

  @override
  void onInit() {
    searchedCategories.value = allCategories;
    super.onInit();
  }

  void onSearchChange(String query) {
    searchQuery.value = query;

    searchedCategories.value = allCategories.search(query, (model) => model.title?.tr ?? '');
  }
}
