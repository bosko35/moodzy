import 'package:flutter/material.dart';

class MyTextStyle {
  MyTextStyle._();

  static TextStyle outfitBlack({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_black", color: color, fontSize: size ?? 16);
  }

  static TextStyle outfitBold({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_bold", color: color, fontSize: size ?? 16);
  }

  static TextStyle outfitExtraBold({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_extra_bold", color: color, fontSize: size ?? 16);
  }

  static TextStyle outfitExtraLight({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_extra_light", color: color, fontSize: size ?? 16);
  }

  static TextStyle outfitLight({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_light", color: color, fontSize: size ?? 16);
  }

  static TextStyle outfitMedium({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_medium", color: color, fontSize: size ?? 16);
  }

  static TextStyle outfitRegular({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_regular", color: color, fontSize: size ?? 16);
  }

  static TextStyle outfitSemiBold({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_semi_bold", color: color, fontSize: size ?? 16);
  }

  static TextStyle outfitThin({double? size, Color? color}) {
    return TextStyle(fontFamily: "outfit_thin", color: color, fontSize: size ?? 16);
  }
}
