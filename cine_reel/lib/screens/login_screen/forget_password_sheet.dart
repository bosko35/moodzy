import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/login_screen/login_text_field.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'login_controller.dart';

class ForgetPasswordSheet extends StatelessWidget {
  final LoginController controller;

  const ForgetPasswordSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          color: cBgColor(context),
          width: double.infinity,
          child: Column(
            spacing: 0,
            children: [
              Container(
                height: 3,
                width: 60,
                color: cDisableMenu(context).withValues(alpha: 0.5),
                margin: EdgeInsets.all(10),
              ),

              Column(
                spacing: 30,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Text(
                          LKeys.forgetPassword.tr,
                          style: MyTextStyle.outfitRegular(color: cTextColor(context), size: 20),
                        ),

                        Text(
                          LKeys.forgetPasswordDesc.tr,
                          style: MyTextStyle.outfitLight(color: cDisableMenu(context), size: 16),
                        ),
                      ],
                    ),
                  ),
                  LoginTextField(
                    controller: controller.emailController,
                    placeholder: LKeys.enterYourEmail,
                    horizontalMargin: 20,
                    heading: LKeys.enterYourEmail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ],
              ),

              SafeArea(
                top: false,
                minimum: EdgeInsets.only(top: 30),
                child: MyTextButton(
                  title: LKeys.reset,
                  onTap: () {
                    controller.forgotPassword();
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
