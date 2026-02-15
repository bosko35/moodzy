import 'dart:ui' as ui;

import 'package:cine_reel/common/helpers/gradient_icon.dart';
import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/screens/reel_screen/reel_page_controller.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen_controller.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_sheet.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReelLockOverlay extends StatelessWidget {
  final ReelController controller;
  final ReelsScreenController reelsScreenController;

  const ReelLockOverlay({super.key, required this.controller, required this.reelsScreenController});

  @override
  Widget build(BuildContext context) {
    Episode? episode = reelsScreenController.episodes[controller.index];
    return Stack(
      children: [
        ClipRect(
          child: BackdropFilter(
            filter: ui.ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(color: Colors.black.withValues(alpha: 0.7)),
          ),
        ),

        Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 15,
            children: [
              Text(LKeys.thisEpisodeIsLocked.tr, style: MyTextStyle.outfitRegular(size: 18, color: cWhite(context))),

              InkWell(
                onTap: () {
                  Get.bottomSheet(
                    WalletSheet(
                      episode: episode,
                      onUnlock: () {
                        reelsScreenController.episodes[controller.index].isLocked = 0;
                        reelsScreenController.episodes.refresh();
                        controller.episode.update((val) {
                          val?.isLocked = 0;
                        });
                        reelsScreenController.unlockEpisode(controller.index);
                      },
                    ),
                    isScrollControlled: true,
                    ignoreSafeArea: false,
                  );
                },
                child: MyCornerRadius(
                  radius: 10,
                  child: Container(
                    color: cBgColor(context),
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: FittedBox(
                      child: Row(
                        spacing: 10,
                        children: [
                          GradientIcon(
                            iconName: MyImages.icLock,
                            width: 20,
                            height: 20,
                            gradient: cSubscriptionGradient(context),
                          ),

                          GradientText(
                            LKeys.unlockNow.tr,
                            gradient: cSubscriptionGradient(context),
                            style: MyTextStyle.outfitRegular(size: 17),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
