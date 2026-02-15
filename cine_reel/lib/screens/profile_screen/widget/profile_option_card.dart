import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileOptionCard extends StatelessWidget {
  final String imageName;
  final double imageSize;
  final String title;
  final Widget? horizontalNear;
  final Widget? horizontalLast;
  final Function()? onTap;

  const ProfileOptionCard({
    super.key,
    required this.imageName,
    required this.title,
    this.horizontalNear,
    this.horizontalLast,
    this.imageSize = 30,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: cSecondaryBG(context),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        margin: EdgeInsets.only(bottom: 3),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all((40 - imageSize) / 2),
              child: SvgIcon(iconName: imageName, width: imageSize, height: imageSize, color: cTextColor(context)),
            ),
            SizedBox(width: 10),
            Text(title.tr, style: MyTextStyle.outfitLight(size: 16, color: cTextColor(context))),
            if (horizontalNear != null) SizedBox(width: 5),
            horizontalNear ?? Container(),
            Spacer(),
            horizontalLast ?? Container(),
          ],
        ),
      ),
    );
  }
}
