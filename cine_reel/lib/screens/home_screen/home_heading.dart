import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeHeading extends StatelessWidget {
  final String heading;
  final Function()? onMoreArrowTap;

  const HomeHeading({super.key, required this.heading, this.onMoreArrowTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10).add(EdgeInsets.only(top: 10, bottom: 2)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(heading.tr, style: MyTextStyle.outfitSemiBold(size: 22, color: cWhite(context))),
          if (onMoreArrowTap != null)
            InkWell(
              onTap: onMoreArrowTap,
              child: SvgIcon(iconName: MyImages.icChevronRight, color: cDisableMenu(context)),
            ),
        ],
      ),
    );
  }
}
