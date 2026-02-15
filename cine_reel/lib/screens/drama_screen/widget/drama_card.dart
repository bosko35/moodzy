import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/screens/drama_screen/drama_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DramaCard extends StatelessWidget {
  const DramaCard({super.key, required this.drama, this.height = 200, this.maxLine = 2});

  final double height;
  final Drama drama;
  final int maxLine;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => DramaScreen(drama: drama), preventDuplicates: false);
      },
      child: Column(
        spacing: 4,
        children: [
          MyCachedImage(
            imageUrl: drama.thumbnail,
            width: height * 0.75,
            height: height,
            cornerRadius: 7,
            shouldAddBorder: true,
          ),
          SizedBox(
            width: height * 0.75,
            child: Text(
              drama.title?.tr ?? '',
              style: MyTextStyle.outfitLight(size: 16, color: cTextColor(context)),
              maxLines: maxLine,
            ),
          ),
        ],
      ),
    );
  }
}
