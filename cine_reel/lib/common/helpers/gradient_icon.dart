import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GradientIcon extends StatelessWidget {
  final String iconName;
  final Gradient? gradient;
  final BoxFit fix;
  final double width;
  final double height;
  final bool isSVG;

  const GradientIcon({
    super.key,
    this.gradient,
    required this.iconName,
    this.fix = BoxFit.fitWidth,
    required this.width,
    required this.height,
    this.isSVG = true,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return (gradient ?? cThemeGradient(context)).createShader(bounds, textDirection: Directionality.of(context));
      },
      blendMode: BlendMode.srcATop,
      child: isSVG
          ? SvgPicture.asset(iconName, fit: fix, width: width, height: height)
          : Image.asset(iconName, fit: fix, width: width, height: height),
    );
  }
}
