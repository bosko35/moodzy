import 'dart:io';
import 'package:flutter/foundation.dart'; // For kIsWeb

import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common/managers/session_manager.dart';
import 'login_controller.dart';
import 'sign_in_with_button.dart';

class LoginBottom extends StatelessWidget {
  const LoginBottom({super.key, required this.controller});

  final LoginController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 15,
      children: [
        /// Continue With
        Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(margin: EdgeInsets.symmetric(horizontal: 25), color: cTextColor(context), height: 1),
                ),
                Text(LKeys.continueWith.tr, style: MyTextStyle.outfitRegular(size: 16, color: cTextColor(context))),
                Expanded(
                  child: Container(margin: EdgeInsets.symmetric(horizontal: 25), color: cTextColor(context), height: 1),
                ),
              ],
            ),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                if (!kIsWeb && Platform.isIOS) SignInWithButton(imageName: MyImages.icApple, onTap: controller.appleLogin),
                SignInWithButton(imageName: MyImages.icGoogle, onTap: controller.googleLogin),
              ],
            ),
          ],
        ),

        /// Agreements
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 10),
            Text(
              LKeys.byProceedingForwardYouAgreeToThe.tr,
              style: MyTextStyle.outfitRegular(size: 15, color: cTextColor(context)),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    controller.openURLScreen(
                      title: LKeys.privacyPolicy,
                      url: SessionManager.shared.getSettings()?.privacyPolicy ?? '',
                    );
                  },
                  child: Text(
                    LKeys.privacyPolicy.tr,
                    style: MyTextStyle.outfitSemiBold(size: 15, color: cTextColor(context)),
                  ),
                ),
                SizedBox(width: 5),
                Text(LKeys.and.tr, style: MyTextStyle.outfitRegular(size: 15, color: cTextColor(context))),
                SizedBox(width: 5),
                InkWell(
                  onTap: () {
                    controller.openURLScreen(
                      title: LKeys.termsAndCondition,
                      url: SessionManager.shared.getSettings()?.termsOfUse ?? '',
                    );
                  },
                  child: Text(
                    LKeys.termsAndCondition.tr,
                    style: MyTextStyle.outfitSemiBold(size: 15, color: cTextColor(context)),
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 1),
      ],
    );
  }
}
