import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'my_back_button.dart';

class TopBar extends StatelessWidget {
  final String title;
  final Widget? horizontalEndWidget;

  const TopBar({super.key, required this.title, this.horizontalEndWidget});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Row(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: MyBackButton(color: cTextColor(context), padding: 15),
              ),
              Text(title.tr, style: MyTextStyle.outfitRegular(size: 20, color: cTextColor(context))),

              Spacer(),

              horizontalEndWidget ?? Container(),
            ],
          ),

          Padding(
            padding: EdgeInsets.all(5),
            child: Divider(color: cWhite(context).withValues(alpha: 0.1)),
          ),
        ],
      ),
    );
  }
}
