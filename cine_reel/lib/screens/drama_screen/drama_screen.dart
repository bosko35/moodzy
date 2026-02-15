import 'package:cine_reel/common/helpers/circle_button.dart';
import 'package:cine_reel/common/helpers/my_back_button.dart';
import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/common/helpers/my_loader.dart';
import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/common/managers/ads/interstitial_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/drama_model/drama_extension.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/screens/drama_screen/drama_screen_controller.dart';
import 'package:cine_reel/screens/episodes_sheet/episode_card_list.dart';
import 'package:cine_reel/screens/home_screen/home_heading.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'widget/drama_card.dart';

class DramaScreen extends StatelessWidget {
  final Drama drama;

  const DramaScreen({super.key, required this.drama});

  @override
  Widget build(BuildContext context) {
    DramaScreenController controller = Get.put(DramaScreenController(drama.obs), tag: 'drama_${drama.id}');

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        InterstitialManager.shared.showAd();
      },
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: Obx(
            () => Column(
              children: [
                Container(
                  height: 60,
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyBackButton(),
                      Spacer(),
                      CircleButton(iconName: MyImages.icShare, size: 20, padding: 6, onTap: controller.shareDrama),
                      SizedBox(width: 10),
                      CircleButton(
                        iconName: controller.drama.value.isSaved == true
                            ? MyImages.icBookmarkFill
                            : MyImages.icBookmark,
                        size: 20,
                        padding: 6,
                        onTap: controller.onSaved,
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                ),

                Expanded(
                  child: controller.drama.value.title == null || controller.drama.value.title?.isEmpty == true
                      ? Center(child: MyLoader())
                      : SingleChildScrollView(
                          child: Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Column(
                                  spacing: 10,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(),
                                    Stack(
                                      alignment: Alignment.bottomCenter,
                                      children: [
                                        MyCachedImage(
                                          imageUrl: controller.drama.value.thumbnail ?? '',
                                          width: 300 * 0.75,
                                          height: 300,
                                          cornerRadius: 15,
                                          shouldAddBorder: true,
                                        ),
                                        InkWell(
                                          onTap: () async {
                                            if (controller.drama.value.episodes?.isNotEmpty == true) {
                                              await goToEpisode(0, controller);
                                            }
                                          },
                                          child: Padding(
                                            padding: EdgeInsets.all(20),
                                            child: MyCornerRadius(
                                              radius: 8,
                                              child: Container(
                                                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 7),

                                                color: cWhite(context),
                                                child: FittedBox(
                                                  child: Row(
                                                    spacing: 5,
                                                    children: [
                                                      SvgIcon(
                                                        iconName: MyImages.icPlay,
                                                        width: 22,
                                                        height: 22,
                                                        color: cBlack(context),
                                                      ),
                                                      Text(
                                                        LKeys.watchNow.tr,
                                                        style: MyTextStyle.outfitMedium(
                                                          size: 15,
                                                          color: cBlack(context),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    Text(
                                      controller.drama.value.title?.tr ?? '',
                                      style: MyTextStyle.outfitMedium(size: 26, color: cTextColor(context)),
                                    ),

                                    Text(
                                      controller.drama.value.description?.tr ?? '',
                                      style: MyTextStyle.outfitLight(color: cLightText(context), size: 17),
                                      textAlign: TextAlign.center,
                                    ),
                                    if (controller.drama.value.episodes?.isNotEmpty ?? false) ...[
                                      Padding(
                                        padding: EdgeInsets.symmetric(vertical: 10),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              (controller.drama.value.episodes?.length ?? 0).toString(),
                                              style: MyTextStyle.outfitRegular(size: 20, color: cTextColor(context)),
                                            ),
                                            Text(
                                              ' : ${LKeys.episodes.tr}',
                                              style: MyTextStyle.outfitThin(size: 20, color: cTextColor(context)),
                                            ),
                                          ],
                                        ),
                                      ),

                                      Container(
                                        height: 0.5,
                                        width: double.infinity,
                                        margin: EdgeInsets.symmetric(horizontal: 20),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              cBgColor(context),
                                              cThemeGradLight(context),
                                              cThemeGradDark(context),
                                              cBgColor(context),
                                            ],
                                            begin: AlignmentDirectional.centerStart,
                                            end: AlignmentDirectional.centerEnd,
                                          ),
                                        ),
                                      ),

                                      EpisodeCardList(
                                        episodes: controller.drama.value.episodes ?? [],
                                        onTap: (index) async {
                                          await goToEpisode(index, controller);
                                        },
                                      ),
                                    ] else
                                      Padding(padding: EdgeInsets.symmetric(vertical: 50), child: MyLoader()),
                                  ],
                                ),
                              ),
                              if (controller.drama.value.moreLikeThis?.isNotEmpty ?? false)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    HomeHeading(heading: LKeys.moreLikeThis),
                                    Container(
                                      margin: EdgeInsets.only(bottom: 50),
                                      height: 250,
                                      child: ListView.builder(
                                        itemCount: controller.drama.value.moreLikeThis?.length ?? 0,
                                        scrollDirection: Axis.horizontal,
                                        padding: EdgeInsets.symmetric(horizontal: 10),
                                        itemBuilder: (context, index) {
                                          return Padding(
                                            padding: EdgeInsets.only(right: 10),
                                            child: DramaCard(drama: (controller.drama.value.moreLikeThis ?? [])[index]),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> goToEpisode(int index, DramaScreenController controller) async {
    await Get.to(
      () => ReelsScreen(
        episodes: (controller.drama.value.episodes ?? []).obs,
        position: index.obs,
        pageType: ReelPageType.dramaScreen,
        isLoading: false.obs,
        drama: controller.drama.value,
      ),
    );

    controller.drama.refresh();
  }
}
