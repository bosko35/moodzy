import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Menu extends StatelessWidget {
  final List<PopupMenuItem> items;
  final Color? color;
  final Function(String)? onSelect;
  final Widget child;

  const Menu({super.key, required this.items, this.color, this.onSelect, required this.child});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      onSelected: (value) {
        if (onSelect != null) {
          onSelect!(value);
        }
      },
      color: cSecondaryBG(context),
      elevation: 3,
      shape: SmoothRectangleBorder(
        borderRadius: SmoothBorderRadius.all(SmoothRadius(cornerRadius: 8, cornerSmoothing: cornerSmoothing)),
      ),
      itemBuilder: (context) => items,
      child: child,
    );
  }
}

PopupMenuItem popupMenuItem({required String text, TextStyle? style}) {
  return PopupMenuItem(
    value: text,
    child: Text(text.tr, style: style ?? MyTextStyle.outfitRegular(size: 16, color: cLightText(Get.context!))),
  );
}
