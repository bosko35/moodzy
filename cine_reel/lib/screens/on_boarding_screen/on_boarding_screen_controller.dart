import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/screens/login_screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingScreenController extends BaseController {
  PageController pageController = PageController();
  RxInt selectedPage = RxInt(0);

  RxList<OnBoarding> onBoardingData = (SessionManager.shared.getSettings()?.onBoardings ?? []).obs;

  void onPageChanged(int value) {
    selectedPage.value = value;
  }

  void onNextTap() {
    if (selectedPage.value < onBoardingData.length - 1) {
      selectedPage.value = selectedPage.value + 1;
      pageController.animateToPage(
        selectedPage.value,
        duration: const Duration(milliseconds: 250),
        curve: Curves.linear,
      );
    } else if (selectedPage.value == onBoardingData.length - 1) {
      SessionManager.shared.setOnBoardingDone(true);
      Get.off(() => const LoginScreen());
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
