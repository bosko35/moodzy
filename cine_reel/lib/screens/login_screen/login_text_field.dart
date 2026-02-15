import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/common/helpers/text_field_heading.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginTextField extends StatefulWidget {
  final TextEditingController controller;
  final String placeholder;
  final String? heading;
  final double horizontalMargin;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Color? color;
  final Function(String text)? onChange;
  final Function(String text)? onSubmitted;

  const LoginTextField({
    super.key,
    required this.controller,
    required this.placeholder,
    this.color,
    this.onChange,
    this.onSubmitted,
    this.obscureText = false,
    this.horizontalMargin = 20,
    this.heading,
    this.keyboardType,
  });

  @override
  State<LoginTextField> createState() => _LoginTextFieldState();
}

class _LoginTextFieldState extends State<LoginTextField> {
  bool isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.heading != null) TextFieldHeading(title: widget.heading ?? ''),
        Container(
          height: 50,
          decoration: ShapeDecoration(
            shape: SmoothRectangleBorder(
              side: BorderSide(color: cWhite(context).withAlpha(60)),
              borderRadius: SmoothBorderRadius(cornerRadius: 10, cornerSmoothing: cornerSmoothing),
            ),
            color: cWhite(context).withValues(alpha: 0.05),
          ),
          margin: EdgeInsets.symmetric(horizontal: widget.horizontalMargin),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: widget.placeholder.tr,
                    hintStyle: MyTextStyle.outfitRegular(color: cTextColor(context).withValues(alpha: .5)),
                    border: InputBorder.none,
                    counterText: '',
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  obscureText: widget.obscureText ? !isPasswordVisible : false,
                  onTapOutside: (event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  keyboardType: widget.keyboardType,
                  cursorColor: cPrimaryColor(context),
                  style: MyTextStyle.outfitRegular(color: cTextColor(context)),
                  controller: widget.controller,
                  textInputAction: TextInputAction.done,
                  onSubmitted: widget.onSubmitted,
                ),
              ),
              if (widget.obscureText)
                GestureDetector(
                  onTap: () {
                    isPasswordVisible = !isPasswordVisible;
                    setState(() {});
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: SvgIcon(
                      iconName: isPasswordVisible ? MyImages.icEyeOff : MyImages.icEye,
                      color: cLightText(context).withValues(alpha: 0.5),
                      height: 30,
                      width: 30,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
