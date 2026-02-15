import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'text_field_heading.dart';

class MyTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String placeholder;
  final String? heading;
  final String? description;
  final Color? placeHolderColor;
  final Color? bgColor;
  final bool? enable;
  final bool isEditor;
  final bool isSecured;
  final double horizontalSpacing;
  final double horizontalMargin;
  final Widget? lastWidget;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final Function()? onTap;
  final Function()? onLastWidgetTap;
  final Function(String query)? onChange;

  const MyTextField({
    super.key,
    this.controller,
    required this.placeholder,
    this.isEditor = false,
    this.horizontalSpacing = 16,
    this.horizontalMargin = 10,
    this.onChange,
    this.placeHolderColor,
    this.lastWidget,
    this.onTap,
    this.enable,
    this.onLastWidgetTap,
    this.bgColor,
    this.heading,
    this.keyboardType,
    this.isSecured = false,
    this.textCapitalization = TextCapitalization.sentences,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (heading != null) TextFieldHeading(title: heading ?? ''),
        if (description != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(description?.tr ?? '', style: MyTextStyle.outfitLight(color: cTextColor(context), size: 15)),
          ),
        Container(
          height: isEditor ? 130 : 50,
          decoration: ShapeDecoration(
            shape: SmoothRectangleBorder(
              side: BorderSide(color: cWhite(context).withValues(alpha: 0.1), width: 0.5),
              borderRadius: SmoothBorderRadius(cornerRadius: 10, cornerSmoothing: cornerSmoothing),
            ),
            color: bgColor ?? cSecondaryBG(context),
          ),
          margin: EdgeInsets.symmetric(horizontal: horizontalMargin),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onTap,
                  child: TextField(
                    enabled: enable,
                    textCapitalization: textCapitalization,
                    decoration: InputDecoration(
                      hintText: placeholder.tr,
                      hintStyle: MyTextStyle.outfitLight(
                        color: placeHolderColor ?? cTextColor(context).withValues(alpha: .5),
                      ),
                      border: InputBorder.none,
                      counterText: '',
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: horizontalSpacing),
                    ),
                    obscureText: isSecured,
                    expands: isEditor ? true : false,
                    minLines: isEditor ? null : 1,
                    maxLines: isEditor ? null : 1,
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    cursorColor: cPrimaryColor(context),
                    style: MyTextStyle.outfitLight(color: cTextColor(context)),
                    controller: controller,
                    textInputAction: TextInputAction.newline,
                    keyboardType: keyboardType,
                    onChanged: onChange,
                  ),
                ),
              ),
              if (lastWidget != null) GestureDetector(onTap: onLastWidgetTap ?? onTap, child: lastWidget),
              if (lastWidget != null) SizedBox(width: horizontalSpacing),
            ],
          ),
        ),
      ],
    );
  }
}
