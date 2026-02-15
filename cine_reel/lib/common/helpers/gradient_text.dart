import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GradientText extends StatelessWidget {
  const GradientText(this.text, {super.key, this.gradient, this.style, this.maxLine});

  final String text;
  final int? maxLine;
  final TextStyle? style;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => (gradient ?? cThemeGradient(context)).createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
        textDirection: Directionality.of(context),
      ),
      child: Text(text.tr, style: style, maxLines: maxLine, overflow: TextOverflow.ellipsis),
    );
  }
}
