import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TextFieldHeading extends StatelessWidget {
  final String title;
  final EdgeInsets? padding;
  final Widget? secondaryWidget;

  const TextFieldHeading({super.key, required this.title, this.secondaryWidget, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? EdgeInsets.only(left: 20, bottom: 8, right: 20),
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          Text(title.tr, style: MyTextStyle.outfitRegular(color: cTextColor(context), size: 17)),
          SizedBox(width: 10),
          if (secondaryWidget != null) secondaryWidget!,
        ],
      ),
    );
  }
}
