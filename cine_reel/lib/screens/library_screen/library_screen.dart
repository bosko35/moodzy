import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/dashboard_screen/widget/dashboard_top_bar.dart';
import 'package:cine_reel/screens/library_screen/library_screen_controller.dart';
import 'package:cine_reel/screens/library_screen/widget/categories_section.dart';
import 'package:cine_reel/screens/library_screen/widget/saved_section.dart';
import 'package:cine_reel/screens/library_screen/widget/unlock_section.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LibraryScreenController controller = Get.put(LibraryScreenController());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            DashboardTopBar(title: LKeys.library),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  tabOption(imageName: MyImages.icCategory, title: LKeys.categories, tab: 0, controller: controller),
                  tabOption(imageName: MyImages.icBookmarkFill, title: LKeys.saved, tab: 1, controller: controller),
                  tabOption(imageName: MyImages.icUnlock, title: LKeys.unlocked, tab: 2, controller: controller),
                ],
              ),
            ),
            SizedBox(height: 3),
            Divider(color: cWhite(context).withValues(alpha: 0.1)),
          ],
        ),
        SizedBox(height: 10),

        Expanded(
          child: PageView(
            controller: controller.pageController,
            onPageChanged: controller.onPageChanged,
            children: [CategoriesSection(), SavedSection(), UnlockSection()],
          ),
        ),
        // Expanded(
        //   child: Obx(() => tabSection(selectedTab: controller.selectedTab.value, controller: controller)),
        // ),
      ],
    );
  }

  // Widget tabSection({required LibraryTab selectedTab, required LibraryScreenController controller}) {
  //   switch (selectedTab) {
  //     case LibraryTab.categories:
  //       return CategoriesSection();
  //     case LibraryTab.saved:
  //       return SavedSection();
  //     case LibraryTab.unlocked:
  //       return UnlockSection();
  //   }
  // }

  Widget tabOption({
    required String imageName,
    required String title,
    required int tab,
    required LibraryScreenController controller,
  }) {
    return Obx(() {
      bool isSelected = tab == controller.selectedTab.value;
      BuildContext context = Get.context!;
      return Expanded(
        child: InkWell(
          onTap: () {
            controller.changePage(tab);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5,
            children: [
              SvgIcon(iconName: imageName, height: 20, color: isSelected ? cTextColor(context) : cDisableMenu(context)),
              Text(
                title.tr,
                style: isSelected
                    ? MyTextStyle.outfitSemiBold(size: 18, color: cTextColor(context))
                    : MyTextStyle.outfitRegular(size: 18, color: cDisableMenu(context)),
              ),
            ],
          ),
        ),
      );
    });
  }
}
