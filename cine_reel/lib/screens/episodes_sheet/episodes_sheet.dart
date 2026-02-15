import 'package:cine_reel/common/helpers/gradient_border.dart';
import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/drama_model/drama_extension.dart';
import 'package:cine_reel/screens/episodes_sheet/episode_card_list.dart';
import 'package:cine_reel/screens/reels_screen/reels_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EpisodesSheet extends StatelessWidget {
  final ReelsScreenController reelsScreenController;

  const EpisodesSheet({super.key, required this.reelsScreenController});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.6,
      color: cBgColor(context),
      child: Obx(
        () => Column(
          children: [
            Container(
              height: 2,
              width: 50,
              margin: EdgeInsets.symmetric(vertical: 15),
              decoration: ShapeDecoration(shape: StadiumBorder(), color: cWhite(context).withValues(alpha: 0.2)),
            ),
            _DramaIndexCard(reelsScreenController.drama, reelsScreenController.episodes),

            Padding(
              padding: EdgeInsets.all(5),
              child: Divider(color: cWhite(context).withValues(alpha: 0.1)),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 100, right: 10, left: 10),
                  child: EpisodeCardList(
                    episodes: reelsScreenController.episodes,
                    nowPlayingEpisodeId: reelsScreenController.currentEpisode?.id,
                    onTap: (index) {
                      Get.back();
                      reelsScreenController.jumpToEpisode(index);
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DramaIndexCard extends StatelessWidget {
  final Drama? drama;
  final List<Episode> episodes;

  const _DramaIndexCard(this.drama, this.episodes);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          SizedBox(
            height: 110,
            child: AspectRatio(
              aspectRatio: 0.75,
              child: MyCachedImage(
                imageUrl: drama?.thumbnail,
                width: 100,
                height: 100,
                cornerRadius: 7,
                shouldAddBorder: true,
              ),
            ),
          ),
          SizedBox(width: 10),
          Column(
            spacing: 7,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(drama?.title?.tr ?? '', style: MyTextStyle.outfitMedium(size: 17, color: cTextColor(context))),

              Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Text(
                  drama?.categoriesString ?? '',
                  style: MyTextStyle.outfitLight(size: 15, color: cLightText(context)),
                ),
              ),

              GradientBorder(
                strokeWidth: 0.5,
                radius: 7,
                gradient: cThemeGradient(context),
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                  child: FittedBox(
                    child: Row(
                      children: [
                        Text(
                          "${episodes.length} ",
                          style: MyTextStyle.outfitRegular(size: 15, color: cTextColor(context)),
                        ),

                        Text(
                          ": ${LKeys.episode.tr}",
                          style: MyTextStyle.outfitLight(size: 15, color: cLightText(context)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
