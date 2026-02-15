import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoDataView extends StatelessWidget {
  const NoDataView({super.key, this.config, this.child, this.showShow = true});

  final NoDataConfig? config;
  final Widget? child;
  final bool showShow;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (showShow)
          SafeArea(
            top: false,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    config?.title?.tr ?? LKeys.noDataFound.tr,
                    style: MyTextStyle.outfitSemiBold(color: cTextColor(context), size: 20),
                  ),
                  SizedBox(height: 10),
                  if (config?.description?.tr != null)
                    Text(
                      config?.description?.tr ?? '',
                      style: MyTextStyle.outfitRegular(size: 16, color: cDisableMenu(context)),
                      textAlign: TextAlign.center,
                    ),
                  Container(width: double.infinity),
                ],
              ),
            ),
          ),
        child ?? Container(),
      ],
    );
  }
}

class NoDataConfig {
  final String? title;
  final String? description;

  NoDataConfig({this.title, this.description});
}
