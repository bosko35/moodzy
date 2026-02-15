import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyBackButton extends StatelessWidget {
  final Color? color;
  final double padding;

  const MyBackButton({super.key, this.color, this.padding = 20});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.back();
      },
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: SvgIcon(iconName: MyImages.icBack, color: color ?? cDisableMenu(context), height: 20, width: 20),
      ),
    );
  }
}
