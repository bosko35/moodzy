import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'on_boarding_screen_controller.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingScreenController());
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Obx(
        () => Stack(
          children: controller.onBoardingData.isEmpty
              ? [
                  Center(
                    child: Text(
                      "Please add OnBoardings in Settings of Admin Panel.",
                      style: MyTextStyle.outfitMedium(),
                    ),
                  ),
                ]
              : [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: OnBoardingTopBGView(index: controller.selectedPage.value, controller: controller),
                      ),

                      SizedBox(
                        height: 180,
                        child: PageView.builder(
                          controller: controller.pageController,
                          itemCount: controller.onBoardingData.length,
                          onPageChanged: controller.onPageChanged,
                          itemBuilder: (context, index) {
                            OnBoarding data = controller.onBoardingData[index];
                            return OnBoardingView(
                              title: (data.title ?? "").tr,
                              description: (data.description ?? '').tr,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 18),
                      MyTextButton(
                        title: (controller.selectedPage.value == controller.onBoardingData.length - 1)
                            ? LKeys.explore
                            : LKeys.next,
                        bgGradient: cThemeGradient(context),
                        foreGroundColor: cWhite(context),
                        onTap: controller.onNextTap,
                      ),
                      SizedBox(height: AppBar().preferredSize.height),
                    ],
                  ),
                ],
        ),
      ),
    );
  }
}

class OnBoardingTopBGView extends StatelessWidget {
  final int index;
  final OnBoardingScreenController controller;

  const OnBoardingTopBGView({super.key, required this.index, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: MyCachedImage(
          height: double.infinity,
          width: Get.width,
          fit: BoxFit.fitHeight,
          imageUrl: controller.onBoardingData[index].image,
          shouldShowPlaceholder: false,
        ),
      ),
    );
  }
}

class OnBoardingView extends StatelessWidget {
  final String title;
  final String description;

  const OnBoardingView({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40),
      padding: EdgeInsets.only(top: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: MyTextStyle.outfitBold(size: 24, color: cWhite(context)),
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: MyTextStyle.outfitLight(size: 19, color: cLightText(context)),
            textAlign: TextAlign.center,
            maxLines: 3,
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
