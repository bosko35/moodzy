import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyTextButton extends StatelessWidget {
  final String title;
  final Function()? onTap;
  final Color? foreGroundColor;
  final Gradient? bgGradient;
  final double radius;
  final double horizontalMargin;
  final double bottomMargin;

  const MyTextButton({
    super.key,
    required this.title,
    this.onTap,
    this.foreGroundColor,
    this.bgGradient,
    this.radius = 10,
    this.horizontalMargin = 20,
    this.bottomMargin = 20,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomMargin, left: horizontalMargin, right: horizontalMargin),
        child: MyCornerRadius(
          radius: 10,
          child: Container(
            decoration: BoxDecoration(
              gradient: bgGradient ?? LinearGradient(colors: [cWhite(context), cWhite(context)]),
            ),
            width: double.infinity,
            height: 50,
            alignment: Alignment.center,
            child: Text(
              title.tr,
              style: MyTextStyle.outfitMedium(size: 18, color: foreGroundColor ?? cBgColor(context)),
            ),
          ),
        ),
      ),
    );
  }
}
