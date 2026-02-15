import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:flutter/src/widgets/page_view.dart';
import 'package:get/get.dart';

class LibraryScreenController extends BaseController {
  RxInt selectedTab = 0.obs;

  PageController pageController = PageController();

  void onPageChanged(int value) {
    selectedTab.value = value;
  }

  void changePage(int value) {
    pageController.jumpToPage(value);
  }
}
