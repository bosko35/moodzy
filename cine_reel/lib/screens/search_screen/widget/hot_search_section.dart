import 'package:cine_reel/common/helpers/gradient_icon.dart';
import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/text_field_heading.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/drama_screen/drama_screen.dart';
import 'package:cine_reel/screens/search_screen/search_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HotSearchSection extends StatelessWidget {
  final SearchScreenController controller;

  const HotSearchSection({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return controller.hotSearches.isEmpty
          ? Container()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFieldHeading(title: LKeys.hotSearch),
                const SizedBox(height: 8),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 10,
                    children: [
                      for (final hotSearch in controller.hotSearches)
                        InkWell(
                          onTap: () {
                            Get.to(() => DramaScreen(drama: hotSearch));
                          },
                          child: Container(
                            decoration: ShapeDecoration(
                              shape: StadiumBorder(),
                              gradient: cThemeGradient(context).withOpacity(0.1),
                            ),

                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ).add(EdgeInsets.only(right: 10)),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 8,
                              children: [
                                GradientIcon(iconName: MyImages.icHot, width: 22, height: 22),
                                GradientText(hotSearch.title?.tr ?? '', style: MyTextStyle.outfitLight(size: 15)),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            );
    });
  }
}
