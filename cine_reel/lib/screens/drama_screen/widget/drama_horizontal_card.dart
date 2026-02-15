import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/drama_model/drama_extension.dart';
import 'package:cine_reel/screens/drama_screen/drama_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DramaHorizontalCard extends StatelessWidget {
  const DramaHorizontalCard({super.key, required this.drama, this.height = 125, this.maxLine = 2});

  final double height;
  final Drama drama;
  final int maxLine;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => DramaScreen(drama: drama));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          spacing: 10,
          children: [
            MyCachedImage(
              imageUrl: drama.thumbnail ?? '',
              width: height * 0.75,
              height: height,
              cornerRadius: 7,
              shouldAddBorder: true,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    drama.title?.tr ?? '',
                    style: MyTextStyle.outfitMedium(size: 19, color: cTextColor(context)),
                    maxLines: maxLine,
                  ),

                  GradientText(drama.categoriesString, style: MyTextStyle.outfitThin(size: 14)),

                  SizedBox(height: 5),
                  Text(
                    drama.description?.tr ?? '',
                    style: MyTextStyle.outfitLight(size: 14, color: cDisableMenu(context)).copyWith(height: 1.1),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
