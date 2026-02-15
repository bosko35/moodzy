import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgIcon extends StatelessWidget {
  final String iconName;
  final Color? color;
  final BoxFit fix;
  final double? width;
  final double? height;

  const SvgIcon({super.key, required this.iconName, this.fix = BoxFit.fitWidth, this.width, this.height, this.color});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      iconName,
      matchTextDirection: true,
      fit: fix,
      width: width,
      height: height,
      colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
    );
  }
}
