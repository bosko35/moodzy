import 'package:cine_reel/common/helpers/black_gradient_shadow.dart';
import 'package:cine_reel/common/helpers/my_back_button.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReelsTopBar extends StatelessWidget {
  final ReelsScreenController controller;

  const ReelsTopBar({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlackGradientShadow(height: 80 + AppBar().preferredSize.height),
        SafeArea(
          bottom: false,
          child: SizedBox(
            height: 50,
            child: Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 0),
                MyBackButton(color: cWhite(context), padding: 10),
                Expanded(
                  child: Obx(
                    () => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.drama?.title?.tr ?? '',
                          style: MyTextStyle.outfitRegular(size: 17, color: cWhite(context)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Container(
                          margin: EdgeInsets.only(top: 2),
                          decoration: ShapeDecoration(
                            shape: StadiumBorder(side: BorderSide(color: cWhite(context))),
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                          child: Text(
                            '${LKeys.ep.tr}: ${controller.currentEpisode?.episodeNumber ?? 0}',
                            style: MyTextStyle.outfitRegular(size: 12, color: cWhite(context)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
