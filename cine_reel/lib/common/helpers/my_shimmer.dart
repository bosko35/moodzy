import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MyShimmer extends StatelessWidget {
  const MyShimmer({super.key, required this.height, required this.width, this.margin, this.cornerRadius = 0});

  final double? height;
  final double? width;
  final EdgeInsetsGeometry? margin;
  final double cornerRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: margin,
      child: ClipSmoothRect(
        radius: SmoothBorderRadius(cornerRadius: cornerRadius, cornerSmoothing: cornerSmoothing),
        child: Shimmer.fromColors(
          baseColor: cSecondaryBG(context),
          highlightColor: Color(0xFF2E2E2E),
          child: Container(height: height, width: width, color: cBgColor(context)),
        ),
      ),
    );
  }
}
