import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/common/helpers/my_switch.dart';
import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/user_model/user_model.dart';
import 'package:cine_reel/screens/dashboard_screen/widget/dashboard_top_bar.dart';
import 'package:cine_reel/screens/manage_profile_screen/manage_profile_screen.dart';
import 'package:cine_reel/screens/profile_screen/profile_screen_controller.dart';
import 'package:cine_reel/screens/profile_screen/widget/profile_option_card.dart';
import 'package:cine_reel/screens/select_language_screen/select_language_screen.dart';
import 'package:cine_reel/screens/subscription_screen/subscription_screen.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WalletController walletController = Get.find<WalletController>();
    ProfileScreenController controller = Get.put(ProfileScreenController());
    return Obx(
      () => Column(
        children: [
          DashboardTopBar(title: LKeys.profile),
          _profileCard(controller),
          if (!walletController.isSubscribe.value)
            SizedBox(
              height: 150,
              child: PageView.builder(
                itemCount: walletController.subscriptionPackages.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return SubscriptionPackageCard(
                    padding: EdgeInsets.all(10),
                    package: walletController.subscriptionPackages[index],
                  );
                },
              ),
            )
          else
            SizedBox(height: 3),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (walletController.isSubscribe.isFalse)
                    ProfileOptionCard(
                      imageName: MyImages.icRestoreSubscription,
                      title: LKeys.restoreSubscription,
                      onTap: () {
                        walletController.restoreSubscription();
                      },
                    ),
                  ProfileOptionCard(
                    imageName: MyImages.icSettingLanguage,
                    title: LKeys.languages,
                    onTap: () {
                      Get.to(() => SelectLanguageScreen(languageNavigationType: LanguageNavigationType.fromSetting));
                    },
                  ),
                  ProfileOptionCard(
                    imageName: MyImages.icNotification,
                    title: LKeys.notifications,
                    horizontalLast: MySwitch(
                      isOn: controller.isNotificationOn,
                      onChange: controller.onNotificationChange,
                    ),
                  ),
                  // ProfileOptionCard(
                  //   imageName: MyImages.icNotification,
                  //   title: 'isPro',
                  //   horizontalLast: MySwitch(
                  //     isOn: walletController.isSubscribe,
                  //     onChange: (value) {
                  //       walletController.isSubscribe.value = value;
                  //     },
                  //   ),
                  // ),
                  ProfileOptionCard(
                    imageName: MyImages.icTerms,
                    title: LKeys.termsAndCondition,
                    onTap: () {
                      controller.openURLScreen(
                        title: LKeys.termsAndCondition,
                        url: SessionManager.shared.getSettings()?.termsOfUse ?? '',
                      );
                    },
                  ),
                  ProfileOptionCard(
                    imageName: MyImages.icTerms,
                    title: LKeys.privacyPolicy,
                    onTap: () {
                      controller.openURLScreen(
                        title: LKeys.privacyPolicy,
                        url: SessionManager.shared.getSettings()?.privacyPolicy ?? '',
                      );
                    },
                  ),
                  ProfileOptionCard(imageName: MyImages.icHelp, title: LKeys.help, onTap: controller.onHelpTap),
                  ProfileOptionCard(
                    imageName: MyImages.icLogout,
                    title: LKeys.logOut,
                    onTap: controller.showLogOutSheet,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _profileCard(ProfileScreenController controller) {
    BuildContext context = Get.context!;
    WalletController walletController = Get.find<WalletController>();
    return InkWell(
      onTap: () async {
        await Get.to(() => ManageProfileScreen());
        controller.refreshUser();
      },
      child: Obx(() {
        User user = controller.user.value;
        return Container(
          color: cSecondaryBG(context),
          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          child: Row(
            children: [
              MyProfileCachedImage(
                fullname: user.fullname ?? '',
                height: 60,
                width: 60,
                imageUrl: user.profileImage,
                cornerRadius: 30,
              ),

              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 10,
                    children: [
                      Text(user.fullname ?? '', style: MyTextStyle.outfitMedium(size: 17, color: cTextColor(context))),

                      if (walletController.isSubscribe.value)
                        GradientText(
                          onlyPlusName,
                          style: MyTextStyle.outfitBlack(size: 18),
                          gradient: cSubscriptionGradient(context),
                        ),
                    ],
                  ),
                  Text(LKeys.manageProfile.tr, style: MyTextStyle.outfitLight(size: 15, color: cLightText(context))),
                ],
              ),
              Spacer(),
              SvgIcon(iconName: MyImages.icChevronRight, color: cTextColor(context), height: 30, width: 30),
            ],
          ),
        );
      }),
    );
  }
}
