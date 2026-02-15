import 'package:flutter/material.dart';

class ColorRes {
  /// For Cha
  static Color backGroudColor = Color(0xFF121212);
  static Color primaryColor = Color(0xFFFF6BB3);
  static Color whiteColor = Color(0xFFFFFFFF);
  static Color textColor = Color(0xFFAFAFAF);
  static Color lightText = Color(0xFF868686);
  static Color themeGradLight = Color(0xFFFFAD73);
  static Color secondaryBG = Color(0xFF1A1A1A);
  static Color disableMenuColor = Color(0xFF606060);
  static Color blackColor = Color(0xFF140F17);
  static Color subscriptionBrown = Color(0xFF704529);
  static Color subscriptionLightGrad = Color(0xFFF8DAC8);
  static Color subscriptionDarkGrad = Color(0xFFB6947E);
  static Color greenColor = Color(0xff1fcd50);
  static Color redColor = Color(0xffd34040);
}

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: ColorRes.backGroudColor,
  splashColor: Colors.transparent,
  highlightColor: Colors.transparent,
  primaryColor: ColorRes.primaryColor,
  textSelectionTheme: TextSelectionThemeData(
    selectionColor: ColorRes.primaryColor.withValues(alpha: 0.1),
    cursorColor: ColorRes.primaryColor,
    selectionHandleColor: ColorRes.primaryColor,
  ),
  textTheme: TextTheme(
    labelLarge: TextStyle(color: ColorRes.whiteColor),

    labelSmall: TextStyle(color: ColorRes.textColor),
    bodySmall: TextStyle(color: ColorRes.lightText),
    bodyLarge: TextStyle(color: ColorRes.themeGradLight),
    bodyMedium: TextStyle(color: ColorRes.primaryColor),
    labelMedium: TextStyle(color: ColorRes.secondaryBG),
    headlineLarge: TextStyle(color: ColorRes.disableMenuColor),
    headlineMedium: TextStyle(color: ColorRes.blackColor),
    displayLarge: TextStyle(color: ColorRes.subscriptionDarkGrad),
    displayMedium: TextStyle(color: ColorRes.subscriptionLightGrad),
    displaySmall: TextStyle(color: ColorRes.subscriptionBrown),
  ),

  navigationBarTheme: NavigationBarThemeData(backgroundColor: Color(0xFF1A1A1A)),
);

Color cBgColor(BuildContext context) => Theme.of(context).scaffoldBackgroundColor;

Color cWhite(BuildContext context) => Theme.of(context).textTheme.labelLarge!.color!;

Color cBlack(BuildContext context) => Theme.of(context).textTheme.headlineMedium!.color!;

Color cLightText(BuildContext context) => Theme.of(context).textTheme.bodySmall!.color!;

Color cSecondaryBG(BuildContext context) => Theme.of(context).textTheme.labelMedium!.color!;

Color cNavigationBarBG(BuildContext context) => Theme.of(context).navigationBarTheme.backgroundColor!;

Color cTextColor(BuildContext context) => Theme.of(context).textTheme.labelSmall!.color!;

Color cDisableMenu(BuildContext context) => Theme.of(context).textTheme.headlineLarge!.color!;

Color cPrimaryColor(BuildContext context) => Theme.of(context).primaryColor;

Color cSubscriptionBrown(BuildContext context) => Theme.of(context).textTheme.displaySmall!.color!;

Color cSubscriptionLightGrad(BuildContext context) => Theme.of(context).textTheme.displayMedium!.color!;

Color cThemeGradLight(BuildContext context) => Theme.of(context).textTheme.bodyLarge!.color!;

Color cThemeGradDark(BuildContext context) => Theme.of(context).textTheme.bodyMedium!.color!;

Color cGreen(BuildContext context) => ColorRes.greenColor;

Color cRed(BuildContext context) => ColorRes.redColor;

Gradient cThemeGradient(BuildContext context) => LinearGradient(
  colors: [cThemeGradLight(context), cThemeGradDark(context)],
  begin: AlignmentDirectional.centerStart,
  end: AlignmentDirectional.centerEnd,
);

Gradient cSubscriptionGradient(BuildContext context) => LinearGradient(
  colors: [cSubscriptionLightGrad(context), Theme.of(context).textTheme.displayLarge!.color!],
  begin: AlignmentDirectional.topStart,
  end: AlignmentDirectional.bottomEnd,
);
