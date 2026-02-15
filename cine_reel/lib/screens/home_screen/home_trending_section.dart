import 'dart:math';

import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/drama_model/drama_extension.dart';
import 'package:cine_reel/screens/drama_screen/drama_screen.dart';
import 'package:cine_reel/screens/home_screen/home_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'home_heading.dart';

class HomeTrendingSection extends StatelessWidget {
  const HomeTrendingSection({super.key, required this.controller});

  final HomeScreenController controller;

  @override
  Widget build(BuildContext context) {
    return controller.trendingDramas.isEmpty
        ? Container()
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeading(heading: LKeys.trendingNow),
              SizedBox(
                height: 180, // Fixed height for horizontal list
                child: ListView.separated(
                  itemCount: controller.trendingDramas.length,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  separatorBuilder: (context, index) => SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: 130, // Fixed width for each card
                      child: _TrendContentCard(controller: controller, index: index),
                    );
                  },
                ),
              ),
            ],
          );
  }
}

class _TrendContentCard extends StatelessWidget {
  const _TrendContentCard({required this.controller, required this.index});

  final HomeScreenController controller;
  final int index;

  @override
  Widget build(BuildContext context) {
    Drama drama = controller.trendingDramas[index];
    return InkWell(
      onTap: () {
        Get.to(() => DramaScreen(drama: drama));
      },
      child: Row(
        children: [
          MyCornerRadius(
            radius: 7,
            child: AspectRatio(
              aspectRatio: 0.75,
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  MyCachedImage(
                    imageUrl: drama.thumbnail,
                    width: double.infinity,
                    height: double.infinity,
                    cornerRadius: 7,
                    shouldAddBorder: true,
                  ),
                  Container(
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        transform: GradientRotation(-0.4),
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [cThemeGradLight(context).withValues(alpha: 0), cThemeGradDark(context)],
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      "${index + 1}",
                      style: MyTextStyle.outfitExtraBold(size: 50, color: cWhite(context)).copyWith(height: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(height: 3),
                Text(
                  drama.title?.tr ?? '',
                  style: MyTextStyle.outfitMedium(size: 19, color: cTextColor(context)),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 2),

                GradientText(
                  drama.categoriesString,
                  maxLine: 1,
                  style: MyTextStyle.outfitThin(size: 14, color: cTextColor(context)),
                ),

                SizedBox(height: 7),

                Container(
                  decoration: ShapeDecoration(
                    shape: SmoothRectangleBorder(
                      side: BorderSide(color: cTextColor(context), width: 0.5),
                      borderRadius: SmoothBorderRadius(cornerRadius: 6, cornerSmoothing: cornerSmoothing),
                    ),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  child: FittedBox(
                    child: Row(
                      children: [
                        Text(
                          "${LKeys.eps.tr} : ",
                          style: MyTextStyle.outfitLight(size: 13, color: cTextColor(context)),
                        ),

                        Text(
                          "${drama.episodesCount ?? 0}",
                          style: MyTextStyle.outfitRegular(size: 13, color: cTextColor(context)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
