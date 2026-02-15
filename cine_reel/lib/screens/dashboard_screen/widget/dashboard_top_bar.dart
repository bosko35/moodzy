import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardTopBar extends StatelessWidget {
  final String title;
  final Widget? lastWidget;
  final double opacity;

  const DashboardTopBar({super.key, required this.title, this.lastWidget, this.opacity = 0.25});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: (lastWidget != null) ? MainAxisAlignment.spaceBetween : MainAxisAlignment.center,
            children: [
              if (lastWidget != null) IgnorePointer(child: Opacity(opacity: 0, child: lastWidget)),
              Text(
                title.tr,
                style: MyTextStyle.outfitExtraBold(size: 35, color: cWhite(context).withValues(alpha: opacity)),
              ),
              if (lastWidget != null) lastWidget!,
            ],
          ),
        ),
      ),
    );
  }
}
