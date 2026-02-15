import 'package:cine_reel/common/extensions/color_extension.dart';
import 'package:cine_reel/common/helpers/gradient_border.dart';
import 'package:cine_reel/common/helpers/gradient_icon.dart';
import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/common/helpers/top_bar.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/screens/on_boarding_screen/on_boarding_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'select_language_screen_controller.dart';

enum LanguageNavigationType { fromStart, fromSetting }

class SelectLanguageScreen extends StatelessWidget {
  final LanguageNavigationType languageNavigationType;

  const SelectLanguageScreen({super.key, required this.languageNavigationType});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SelectLanguageScreenController());
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (languageNavigationType == LanguageNavigationType.fromStart) ...[
              SizedBox(height: 20),
              _TopBar(),
            ] else
              TopBar(title: LKeys.languages),
            Expanded(
              child: ListView.builder(
                itemCount: controller.languages.length,
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: languageNavigationType == LanguageNavigationType.fromStart ? 25 : 0,
                ),
                itemBuilder: (context, index) {
                  Language language = controller.languages[index];
                  return Obx(() {
                    bool isSelected = language == controller.selectedLanguage.value;
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 4),
                      child: _LanguageCard(isSelected: isSelected, controller: controller, language: language),
                    );
                  });
                },
              ),
            ),

            MyTextButton(
              title: LKeys.continue_.tr,
              onTap: () {
                SessionManager.shared.setLanguageSelectionDone(true);
                if (languageNavigationType == LanguageNavigationType.fromStart) {
                  Get.off(() => OnBoardingScreen());
                } else {
                  Get.back();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({super.key, required this.isSelected, required this.controller, required this.language});

  final bool isSelected;
  final SelectLanguageScreenController controller;
  final Language language;

  @override
  Widget build(BuildContext context) {
    return GradientBorder(
      gradient: isSelected ? cThemeGradient(context) : cSecondaryBG(context).toGradient(),
      radius: 10,
      strokeWidth: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
        child: ClipSmoothRect(
          radius: SmoothBorderRadius(cornerRadius: 8, cornerSmoothing: cornerSmoothing),
          child: GestureDetector(
            onTap: () {
              controller.onLanguageChange(language);
            },
            child: Container(
              height: 60,
              alignment: Alignment.center,
              color: cSecondaryBG(context),
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                spacing: 20,
                children: [
                  GradientBorder(
                    gradient: isSelected ? cThemeGradient(context) : cLightText(context).toGradient(),
                    radius: 12.5,
                    strokeWidth: 2,
                    child: Container(
                      margin: EdgeInsets.all(2),
                      width: 20,
                      height: 20,
                      decoration: ShapeDecoration(
                        shape: CircleBorder(side: BorderSide(color: cSecondaryBG(context), width: 3)),
                        gradient: isSelected ? cThemeGradient(context) : Colors.transparent.toGradient(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          language.localizedTitle ?? '',
                          style: MyTextStyle.outfitLight(size: 15, color: cLightText(context)),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                        Text(
                          language.title ?? '',
                          style: MyTextStyle.outfitMedium(size: 17, color: cLightText(context)),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 70,
          height: 70,
          padding: const EdgeInsets.all(15),
          margin: EdgeInsets.only(left: 30),
          decoration: ShapeDecoration(
            gradient: cThemeGradient(context).withOpacity(0.2),
            shape: SmoothRectangleBorder(borderRadius: SmoothBorderRadius(cornerRadius: 15)),
          ),
          child: GradientIcon(iconName: MyImages.icLanguage, width: 50, height: 50),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                LKeys.selectYourPreferred.tr,
                style: MyTextStyle.outfitThin(size: 22, color: cWhite(context)).copyWith(height: 1),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              Text(
                LKeys.language.tr,
                style: MyTextStyle.outfitRegular(size: 22, color: cWhite(context)),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
