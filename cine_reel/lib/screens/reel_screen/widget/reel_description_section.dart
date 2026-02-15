import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/common/managers/readmore.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/screens/all_episodes_screen/all_episodes_screen.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReelDescriptionSection extends StatelessWidget {
  final ReelsScreenController reelsScreenController;

  const ReelDescriptionSection({super.key, required this.reelsScreenController});

  @override
  Widget build(BuildContext context) {
    Episode? episode = reelsScreenController.currentEpisode;
    final Drama? drama = reelsScreenController.drama;
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            episode?.drama?.title?.tr ?? '',
            style: MyTextStyle.outfitMedium(size: 18, color: cWhite(context)),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Row(
            spacing: 10,
            children: [
              Container(
                margin: EdgeInsets.only(top: 2),
                decoration: ShapeDecoration(
                  shape: StadiumBorder(side: BorderSide(color: cWhite(context))),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                child: Text(
                  '${LKeys.ep.tr}: ${episode?.episodeNumber ?? 0}',
                  style: MyTextStyle.outfitRegular(size: 14, color: cWhite(context)),
                ),
              ),
              InkWell(
                onTap: () {
                  Get.to(
                    () => AllEpisodesScreen(
                      drama: drama ?? Drama(),
                      episode: episode,
                      reelPageType: ReelPageType.watchAll,
                    ),
                  );
                },
                child: Container(
                  margin: EdgeInsets.only(top: 2),
                  decoration: ShapeDecoration(shape: StadiumBorder(), gradient: cThemeGradient(context)),
                  padding: EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ).add(EdgeInsets.only(left: 7)),
                  child: FittedBox(
                    child: Row(
                      spacing: 10,
                      children: [
                        Text(LKeys.watchAll.tr, style: MyTextStyle.outfitRegular(size: 14, color: cWhite(context))),

                        SvgIcon(iconName: MyImages.icChevronRight, height: 20, width: 2, color: cWhite(context)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 200),
            child: SingleChildScrollView(
              child: ReadMoreText(
                episode?.drama?.description?.tr ?? '',
                style: MyTextStyle.outfitLight(color: cWhite(context).withValues(alpha: 0.8)).copyWith(height: 1.15),

                trimMode: TrimMode.Line,
                trimLines: 3,
                trimCollapsedText: ' ${LKeys.showMore.tr}',
                trimExpandedText: '   ${LKeys.showLess.tr}',
                moreStyle: MyTextStyle.outfitMedium(color: cWhite(context).withValues(alpha: 0.8)),
                lessStyle: MyTextStyle.outfitMedium(color: cWhite(context).withValues(alpha: 0.8)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
