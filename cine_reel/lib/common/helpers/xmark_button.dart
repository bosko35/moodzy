import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'svg_icon.dart';

class XmarkButton extends StatelessWidget {
  const XmarkButton({super.key, required this.onTap});

  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTap();
        Get.back();
      },
      child: Container(
        decoration: ShapeDecoration(
          shape: CircleBorder(side: BorderSide(color: cWhite(context).withValues(alpha: 0.2))),
          color: cWhite(context).withValues(alpha: 0.1),
        ),
        padding: EdgeInsets.all(8),
        margin: EdgeInsets.all(10),
        child: SvgIcon(iconName: MyImages.icXmark, height: 16, width: 16),
      ),
    );
  }
}
