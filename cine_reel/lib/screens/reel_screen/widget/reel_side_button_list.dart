import 'package:cine_reel/common/extensions/int_extension.dart';
import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/common/managers/share_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/models/episode_model/episode_extension.dart';
import 'package:cine_reel/screens/all_episodes_screen/all_episodes_screen.dart';
import 'package:cine_reel/screens/episodes_sheet/episodes_sheet.dart';
import 'package:cine_reel/screens/reel_screen/reel_page_controller.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen_controller.dart';
import 'package:cine_reel/screens/report_screen/report_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReelSideButtonList extends StatelessWidget {
  final ReelController controller;
  final ReelsScreenController reelsScreenController;

  const ReelSideButtonList({super.key, required this.controller, required this.reelsScreenController});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Obx(() {
        bool isLiked = controller.episode.value?.isLiked ?? false;
        bool isSaved = controller.episode.value?.isSaved ?? false;
        return Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            IconWithLabel(
              value: (controller.episode.value?.likesCount ?? 0).makeToString(),
              image: isLiked ? MyImages.icHeartFill : MyImages.icHeart,
              iconColor: isLiked ? cRed(context) : cWhite(context),
              onTap: controller.onLikeTap,
            ),
            IconWithLabel(
              value: LKeys.list.tr,
              image: MyImages.icList,
              onTap: () {
                if (reelsScreenController.reelPageType == ReelPageType.dashboard) {
                  Get.to(
                    () => AllEpisodesScreen(
                      drama: reelsScreenController.drama ?? Drama(),
                      episode: controller.episode.value,
                      reelPageType: ReelPageType.sideListSheet,
                    ),
                  );
                } else {
                  Get.bottomSheet(
                    EpisodesSheet(reelsScreenController: reelsScreenController),
                    isScrollControlled: true,
                    ignoreSafeArea: false,
                  );
                }
              },
            ),
            IconWithLabel(
              value: isSaved ? LKeys.saved.tr : LKeys.save.tr,
              image: isSaved ? MyImages.icBookmarkFill : MyImages.icBookmark,
              onTap: controller.onSaved,
            ),
            IconWithLabel(
              value: LKeys.share.tr,
              image: MyImages.icShare,
              onTap: () {
                ShareManager.shared.shareTheContent(key: ShareKeys.episode, value: controller.episode.value?.id ?? 0);
              },
            ),
            IconWithLabel(
              image: MyImages.icReport,
              onTap: () {
                Get.to(() => ReportScreen(drama: reelsScreenController.drama, episode: controller.episode.value));
              },
            ),
            SizedBox(height: 10),
          ],
        );
      }),
    );
  }
}

class IconWithLabel extends StatelessWidget {
  final VoidCallback onTap;
  final String image;
  final String? value;
  final double size;
  final Color? iconColor;

  const IconWithLabel({
    super.key,
    required this.onTap,
    required this.image,
    this.value,
    this.iconColor,
    this.size = 30,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            SvgIcon(iconName: image, width: size, height: size, color: iconColor),
            if (value != null) ...[
              SizedBox(height: 3),
              Text(value ?? '', style: MyTextStyle.outfitMedium(size: 13, color: cWhite(context))),
            ],
          ],
        ),
      ),
    );
  }
}
