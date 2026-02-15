import 'package:cine_reel/common/helpers/menu.dart';
import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReelsBottomPlayerSlider extends StatelessWidget {
  final bool isFromDashboard;
  final ReelsScreenController controller;

  const ReelsBottomPlayerSlider({super.key, this.isFromDashboard = false, required this.controller});

  @override
  Widget build(BuildContext context) {
    if (isFromDashboard) {
      return SliderTheme(
        data: SliderTheme.of(context).copyWith(
          trackHeight: 2,
          padding: EdgeInsets.zero,
          overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
          thumbShape: _InvisibleThumbShape(),
          trackShape: const RectangularSliderTrackShape(),
        ),
        child: Obx(() {
          return Slider(
            value: controller.videoProgress.value,
            onChanged: controller.seekPlayer,
            inactiveColor: cWhite(context).withValues(alpha: 0.3),
            activeColor: cWhite(context),
          );
        }),
      );
    }
    return SafeArea(
      top: false,
      child: Obx(
        () => Container(
          padding: EdgeInsets.symmetric(horizontal: 10),
          height: 60,
          child: Row(
            spacing: 8,
            children: [
              SizedBox(width: 0),
              Obx(() {
                return InkWell(
                  onTap: controller.playPause,
                  child: controller.isPlaying.value
                      ? SvgIcon(iconName: MyImages.icPause, height: 30, width: 30, color: cWhite(context))
                      : SvgIcon(iconName: MyImages.icPlay, height: 30, width: 30, color: cWhite(context)),
                  // tooltip: isPlaying ? 'Pause' : 'Play',
                  // splashRadius: 18,
                );
              }),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: Column(
                    children: [
                      SliderTheme(
                        data: SliderThemeData(trackHeight: 1, thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8)),
                        child: Slider(
                          value: controller.videoProgress.value,
                          onChanged: controller.seekPlayer,
                          inactiveColor: cWhite(context).withValues(alpha: 0.3),
                          activeColor: cWhite(context),
                          padding: EdgeInsets.all(0),
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            controller.currentTime.value,
                            style: MyTextStyle.outfitRegular(size: 12, color: cLightText(context)),
                          ),
                          Text(
                            controller.totalTime.value,
                            style: MyTextStyle.outfitRegular(size: 12, color: cLightText(context)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Obx(
                () => Menu(
                  items: controller.playbackRates.map((e) {
                    return popupMenuItem(text: '${e}x');
                  }).toList(),
                  onSelect: (p0) {
                    controller.setPlaybackRate(double.parse(p0.replaceAll('x', '')));
                  },
                  child: Container(
                    decoration: ShapeDecoration(
                      shape: StadiumBorder(side: BorderSide(color: cLightText(context))),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                    child: Text(
                      '${controller.playbackRate.value}x',
                      style: MyTextStyle.outfitRegular(size: 12, color: cLightText(context)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InvisibleThumbShape extends SliderComponentShape {
  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(15, 5);

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    // 👻 nothing drawn → invisible thumb
  }
}
