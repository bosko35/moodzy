import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:cine_reel/common/extensions/string_extension.dart';
import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/common/helpers/my_shimmer.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';

class MyCachedImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final bool shouldShowPlaceholder;
  final bool shouldAddBaseURL;
  final double cornerRadius;
  final BoxFit fit;
  final bool shouldAddBorder;
  final Color? overlayColor;

  const MyCachedImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.shouldAddBaseURL = true,
    this.cornerRadius = 0,
    this.fit = BoxFit.cover,
    this.shouldAddBorder = false,
    this.overlayColor,
    this.shouldShowPlaceholder = true,
  });

  @override
  Widget build(BuildContext context) {
    // Check if the imageUrl is null, empty, or not a valid URL
    if (imageUrl == null || imageUrl!.isEmpty || !Uri.parse(imageUrl!.addBaseURL()).isAbsolute) {
      return errorWidget();
    }

    return Container(
      foregroundDecoration: shouldAddBorder
          ? ShapeDecoration(
              shape: SmoothRectangleBorder(
                borderRadius: SmoothBorderRadius(cornerRadius: cornerRadius, cornerSmoothing: cornerSmoothing),
                side: BorderSide(
                  strokeAlign: BorderSide.strokeAlignInside,
                  color: cWhite(context).withValues(alpha: 0.2),
                  width: 1.5,
                ),
              ),
            )
          : null,
      child: MyCornerRadius(
        radius: min(((width ?? 0) / 2), cornerRadius),
        child: CachedNetworkImage(
          cacheKey: shouldAddBaseURL ? imageUrl?.addBaseURL() ?? '' : imageUrl,
          imageUrl: shouldAddBaseURL ? imageUrl?.addBaseURL() ?? '' : imageUrl ?? '',
          width: width,
          height: height,
          fit: fit,
          fadeInDuration: Duration.zero,
          fadeOutDuration: Duration.zero,
          color: overlayColor,
          colorBlendMode: BlendMode.multiply,
          errorWidget: (context, url, error) {
            return errorWidget();
          },
          placeholder: (context, url) {
            return shouldShowPlaceholder ? placeHolder() : Container();
          },
        ),
      ),
    );
  }

  Widget placeHolder() {
    return MyShimmer(height: height, width: width);
  }

  Widget errorWidget() {
    return SizedBox(height: height, width: width);
  }
}

class MyProfileCachedImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final double cornerRadius;
  final BoxFit fit;
  final String fullname;

  const MyProfileCachedImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.cornerRadius = 0,
    this.fit = BoxFit.cover,
    required this.fullname,
  });

  @override
  Widget build(BuildContext context) {
    // Check if the imageUrl is null, empty, or not a valid URL
    if (imageUrl == null || imageUrl!.isEmpty || !Uri.parse(imageUrl!.addBaseURL()).isAbsolute) {
      return errorWidget(context);
    }

    return MyCornerRadius(
      radius: min(((width ?? 0) / 2), cornerRadius),
      child: CachedNetworkImage(
        cacheKey: imageUrl?.addBaseURL() ?? '',
        imageUrl: imageUrl?.addBaseURL() ?? '',
        width: width,
        height: height,
        fit: fit,
        fadeInDuration: Duration.zero,
        fadeOutDuration: Duration.zero,
        colorBlendMode: BlendMode.multiply,
        errorWidget: (context, url, error) {
          return errorWidget(context);
        },
        placeholder: (context, url) {
          return placeHolder();
        },
      ),
    );
  }

  Widget placeHolder() {
    return MyShimmer(height: height, width: width);
  }

  Widget errorWidget(BuildContext context) {
    return MyCornerRadius(
      radius: min(((width ?? 0) / 2), cornerRadius),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(gradient: cThemeGradient(context).withOpacity(0.1)),
        height: height,
        width: width,
        child: GradientText(
          fullname.isEmpty ? '' : fullname[0],
          style: MyTextStyle.outfitExtraBold(size: (width ?? 1) / 2),
        ),
      ),
    );
  }
}
