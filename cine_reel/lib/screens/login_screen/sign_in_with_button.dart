import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:flutter/material.dart';

class SignInWithButton extends StatelessWidget {
  final String imageName;
  final Function()? onTap;

  const SignInWithButton({super.key, required this.imageName, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(shape: BoxShape.circle, color: cWhite(context)),
        padding: EdgeInsets.all(15),
        child: SvgIcon(iconName: imageName, width: 20, height: 20),
      ),
    );
  }
}
