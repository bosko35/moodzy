import 'package:cine_reel/utilities/const_res.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';

class MyCornerRadius extends StatelessWidget {
  final Widget child;
  final double radius;

  const MyCornerRadius({super.key, required this.child, required this.radius});

  @override
  Widget build(BuildContext context) {
    return ClipSmoothRect(
      radius: SmoothBorderRadius(cornerRadius: radius, cornerSmoothing: cornerSmoothing),
      child: child,
    );
  }
}
