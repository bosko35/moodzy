import 'package:cine_reel/common/extensions/color_extension.dart';
import 'package:cine_reel/common/helpers/gradient_icon.dart';
import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/managers/ads/banner_ad.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/dashboard_screen/dashboard_controller.dart';
import 'package:cine_reel/screens/home_screen/home_screen.dart';
import 'package:cine_reel/screens/library_screen/library_screen.dart';
import 'package:cine_reel/screens/previews_screen/previews_screen.dart';
import 'package:cine_reel/screens/profile_screen/profile_screen.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:proste_indexed_stack/proste_indexed_stack.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());
    WalletController walletController = Get.find();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(
        () => Column(
          children: [
            Expanded(
              child: ProsteIndexedStack(
                children: [
                  IndexedStackChild(child: HomeScreen()),
                  IndexedStackChild(child: PreviewsScreen(), preload: true),
                  IndexedStackChild(child: LibraryScreen()),
                  IndexedStackChild(child: WalletScreen(), preload: true),
                  IndexedStackChild(child: ProfileScreen(), preload: true),
                ],
                index: controller.selectedScreen.value,
              ),
            ),
            Container(
              color: cNavigationBarBG(context),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    children: [
                      if (walletController.isSubscribe.value == false) BannerAdView(),
                      Row(
                        children: [
                          icon(
                            imageName: MyImages.icHome,
                            tabTitle: LKeys.home,
                            index: 0,
                            context: context,
                            controller: controller,
                          ),
                          icon(
                            imageName: MyImages.icPreviews,
                            tabTitle: LKeys.previews,
                            index: 1,
                            context: context,
                            controller: controller,
                          ),
                          icon(
                            imageName: MyImages.icFolder,
                            tabTitle: LKeys.library,
                            index: 2,
                            context: context,
                            controller: controller,
                          ),
                          icon(
                            imageName: MyImages.icWallet,
                            tabTitle: LKeys.wallet,
                            index: 3,
                            context: context,
                            controller: controller,
                          ),
                          icon(
                            imageName: MyImages.icProfile,
                            tabTitle: LKeys.profile,
                            index: 4,
                            context: context,
                            controller: controller,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget icon({
    required String imageName,
    required String tabTitle,
    required int index,
    int budgeCount = 0,
    required BuildContext context,
    required DashboardController controller,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          controller.selectedScreen.value = index;
        },
        child: Padding(
          padding: EdgeInsets.only(top: 15, bottom: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GradientIcon(
                iconName: imageName,
                width: 28,
                height: 28,
                gradient: controller.selectedScreen.value == index
                    ? cThemeGradient(context)
                    : cDisableMenu(context).toGradient(),
              ),

              GradientText(
                tabTitle.tr.trim(),
                style: MyTextStyle.outfitLight(size: 14),
                gradient: controller.selectedScreen.value == index
                    ? cThemeGradient(context)
                    : cDisableMenu(context).toGradient(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
