import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ConfirmationSheet extends StatelessWidget {
  final String title;
  final String desc;
  final String buttonTitle;
  final Function() onTap;

  const ConfirmationSheet({
    super.key,
    required this.title,
    required this.desc,
    required this.buttonTitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          color: cBgColor(context),
          padding: const EdgeInsets.all(20),
          child: SafeArea(
            top: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 15,
              children: [
                Center(child: Container(height: 3, width: 60, color: cDisableMenu(context).withValues(alpha: 0.5))),
                Text(title.tr, style: MyTextStyle.outfitRegular(size: 18, color: cTextColor(context))),
                Text(desc.tr, style: MyTextStyle.outfitLight(color: cLightText(context), size: 18)),
                const SizedBox(height: 25),
                MyTextButton(
                  title: buttonTitle,
                  horizontalMargin: 0,
                  onTap: () {
                    Get.back();
                    onTap();
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
