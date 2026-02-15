import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/home_screen/home_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_heading.dart';

class HomeContinueWatchingSection extends StatelessWidget {
  const HomeContinueWatchingSection({super.key, required this.controller});

  final HomeScreenController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.continueWatchingEpisodes.isEmpty) {
        return Container();
      } else {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeading(heading: LKeys.continueWatching),

            SizedBox(
              height: 265,
              child: ListView.builder(
                itemCount: controller.continueWatchingEpisodes.length,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 10),
                itemBuilder: (context, index) {
                  var continueEpisode = controller.continueWatchingEpisodes[index];
                  return InkWell(
                    onTap: () {
                      controller.onTapContinueEpisodeCard(continueEpisode);
                    },
                    child: Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Column(
                        spacing: 10,
                        children: [
                          Stack(
                            alignment: Alignment.bottomCenter,
                            children: [
                              MyCachedImage(
                                imageUrl: continueEpisode.drama?.thumbnail,
                                width: 200 * 0.75,
                                height: 200,
                                cornerRadius: 7,
                                shouldAddBorder: true,
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                                decoration: ShapeDecoration(
                                  color: cSecondaryBG(context),
                                  shape: SmoothRectangleBorder(
                                    borderRadius: SmoothBorderRadius.vertical(
                                      top: SmoothRadius(cornerRadius: 10, cornerSmoothing: cornerSmoothing),
                                    ),
                                  ),
                                ),
                                child: FittedBox(
                                  child: Row(
                                    children: [
                                      Text(
                                        "${LKeys.eps.tr} : ",
                                        style: MyTextStyle.outfitLight(size: 16, color: cTextColor(context)),
                                      ),

                                      Text(
                                        "${continueEpisode.episode?.episodeNumber}",
                                        style: MyTextStyle.outfitRegular(size: 16, color: cTextColor(context)),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 140,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 10,
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      width: 140,
                                      height: 3,
                                      decoration: ShapeDecoration(
                                        shape: StadiumBorder(),
                                        color: cWhite(context).withValues(alpha: 0.2),
                                      ),
                                    ),
                                    Container(
                                      width: 140 * continueEpisode.progress,
                                      height: 3,
                                      decoration: ShapeDecoration(shape: StadiumBorder(), color: cTextColor(context)),
                                    ),
                                  ],
                                ),

                                Text(
                                  continueEpisode.drama?.title?.tr ?? '',
                                  style: MyTextStyle.outfitLight(size: 14, color: cTextColor(context)),
                                  maxLines: 2,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }
    });
  }
}
