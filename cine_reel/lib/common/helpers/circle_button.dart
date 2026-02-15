import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';

import 'svg_icon.dart';

class CircleButton extends StatelessWidget {
  final String iconName;
  final double size;
  final double padding;
  final Function()? onTap;

  const CircleButton({super.key, required this.iconName, this.onTap, this.size = 18, this.padding = 6});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: ShapeDecoration(
          shape: CircleBorder(side: BorderSide(color: cWhite(context).withValues(alpha: 0.2))),
          color: cWhite(context).withValues(alpha: 0.1),
        ),
        padding: EdgeInsets.all(padding),
        child: SvgIcon(iconName: iconName, height: size, width: size),
      ),
    );
  }
}
