import 'package:cine_reel/common/helpers/confirmation_sheet.dart';
import 'package:cine_reel/common/helpers/my_loader.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/common/managers/subscription_manager.dart';
import 'package:cine_reel/screens/html_content_screen/html_content_screen.dart';
import 'package:cine_reel/screens/login_screen/login_screen.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BaseController extends FullLifeCycleController {
  RxBool isLoading = false.obs;
  static final share = BaseController();

  void startLoading({bool showLoader = true}) {
    if (!isLoading.value && showLoader) {
      loader();
    }
    isLoading.value = true;
  }

  loader({double? value}) {
    Get.dialog(MyLoader(), barrierColor: Colors.transparent, barrierDismissible: true);
  }

  void stopLoading() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
    isLoading.value = false;
  }

  void showSnackBar(
    String title, {
    bool shouldUseGet = false,
    SnackBarType type = SnackBarType.info,
    String? message,
    Function()? onCompletion,
  }) {
    var context = Get.context!;
    var color = type == SnackBarType.success
        ? cGreen(context)
        : (type == SnackBarType.error ? cRed(context) : cTextColor(context));
    if (shouldUseGet) {
      Get.rawSnackbar(
        messageText: Text(title.tr, style: MyTextStyle.outfitSemiBold(color: color)),
        snackPosition: SnackPosition.BOTTOM,
        borderRadius: 10,
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),

        backgroundColor: cBgColor(context),
        forwardAnimationCurve: Curves.fastLinearToSlowEaseIn,
      );
    } else {
      ScaffoldMessenger.of(Get.context!).showSnackBar(
        SnackBar(
          content: Text(title.tr.toString(), style: MyTextStyle.outfitMedium(color: color)),
          backgroundColor: cSecondaryBG(context),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          dismissDirection: DismissDirection.endToStart,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  void showConfirmSheet({
    required String title,
    required String desc,
    required String buttonTitle,
    required Function() onTap,
  }) {
    Get.bottomSheet(ConfirmationSheet(title: title, desc: desc, buttonTitle: buttonTitle, onTap: onTap));
  }

  void openURLScreen({required String title, required String url}) {
    Get.to(() => HtmlContentScreen(title: title, htmlContent: url));
  }

  bool isMailValid(String text) {
    return RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(text);
  }

  void clearSession() {
    SessionManager.shared.setSubscriptionDone(false);
    SessionManager.shared.setAutoUnlockOn(false);
    SessionManager.shared.setUser(null);
    SessionManager.shared.setLogin(false);

    Get.offAll(() => LoginScreen());

    WalletController controller = Get.find();
    if (controller.isPurchaseConfig.isTrue) {
      controller.isSubscribe.value = false;
      SubscriptionManager.shared.logOut();
    }
  }
}

enum SnackBarType { info, error, success }
