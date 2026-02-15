import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/drama_model/drama_extension.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HorizontalEpisodeCard extends StatelessWidget {
  const HorizontalEpisodeCard({super.key, required this.episode});

  final Episode episode;

  @override
  Widget build(BuildContext context) {
    var height = 125.0;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyCornerRadius(
            radius: 7,
            child: MyCachedImage(
              imageUrl: episode.thumbnail,
              width: height * 0.75,
              height: height,
              cornerRadius: 7,
              shouldAddBorder: true,
            ),
          ),
          SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 0),
                Text(
                  episode.drama?.title?.tr ?? '',
                  style: MyTextStyle.outfitMedium(size: 19, color: cTextColor(context)),
                ),

                Padding(
                  padding: EdgeInsets.only(bottom: 3),
                  child: GradientText(
                    episode.drama?.categoriesString ?? '',
                    style: MyTextStyle.outfitThin(size: 14, color: cTextColor(context)),
                  ),
                ),

                Container(
                  decoration: ShapeDecoration(
                    shape: SmoothRectangleBorder(
                      side: BorderSide(color: cTextColor(context), width: 0.5),
                      borderRadius: SmoothBorderRadius(cornerRadius: 6, cornerSmoothing: cornerSmoothing),
                    ),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  margin: EdgeInsets.only(top: 8),
                  child: FittedBox(
                    child: Row(
                      children: [
                        Text("${LKeys.ep.tr}: ", style: MyTextStyle.outfitLight(size: 13, color: cTextColor(context))),

                        Text(
                          "${episode.episodeNumber ?? 0}",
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
