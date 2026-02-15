import 'dart:ui' as ui;

import 'package:cine_reel/common/helpers/circle_button.dart';
import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/common/helpers/my_loader.dart';
import 'package:cine_reel/screens/dashboard_screen/widget/dashboard_top_bar.dart';
import 'package:cine_reel/screens/home_screen/home_screen_controller.dart';
import 'package:cine_reel/screens/home_screen/home_top_pageview.dart';
import 'package:cine_reel/screens/search_screen/search_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_categories_sections.dart';
import 'home_continue_watching_section.dart';
import 'home_new_release_sections.dart';
import 'home_trending_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    HomeScreenController controller = Get.put(HomeScreenController());
    return Scaffold(
      body: Obx(
        () => Stack(
          children: [
            controller.featuredDramas.isEmpty
                ? Container()
                : MyCachedImage(
                    imageUrl: controller.featuredDramas[controller.selectedPageIndex.value].thumbnail,
                    width: Get.width,
                    height: Get.height * 0.65,
                    overlayColor: Colors.black.withValues(alpha: 0.8),
                    shouldShowPlaceholder: false,
                  ),
            BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(color: Colors.transparent),
            ),
            SingleChildScrollView(
              controller: controller.scrollController,
              physics: AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(bottom: 50),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeTopPageview(controller: controller),

                  Container(
                    color: cBgColor(context),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HomeTrendingSection(controller: controller),
                        if (controller.categories.isNotEmpty) HomeContinueWatchingSection(controller: controller),
                        if (controller.newReleaseDramas.isNotEmpty)
                          HomeNewReleaseSections(dramas: controller.newReleaseDramas),
                        HomeCategoriesSections(controller: controller),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: Duration(milliseconds: 250),
              child: Obx(() {
                bool shouldShowTopBar = controller.scrollOffest.value > 30;
                return Stack(
                  children: [
                    ClipRect(
                      child: SizedBox(
                        child: BackdropFilter(
                          filter: ui.ImageFilter.blur(
                            sigmaX: shouldShowTopBar ? 20 : 0,
                            sigmaY: shouldShowTopBar ? 20 : 0,
                          ),
                          child: Container(
                            color: shouldShowTopBar ? Colors.black45 : Colors.transparent,
                            height: MediaQuery.of(context).padding.top + 60,
                          ),
                        ),
                      ),
                    ),
                    DashboardTopBar(
                      title: appName,
                      lastWidget: CircleButton(
                        iconName: MyImages.icSearch,
                        onTap: () {
                          Get.to(() => SearchScreen());
                        },
                      ),
                    ),
                  ],
                );
              }),
            ),

            if (controller.shouldShowLoaded) MyLoader(),
          ],
        ),
      ),
    );
  }
}
