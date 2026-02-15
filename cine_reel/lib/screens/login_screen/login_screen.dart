import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/login_screen/create_account_screen.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'forget_password_sheet.dart';
import 'login_bottom.dart';
import 'login_controller.dart';
import 'login_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LoginController controller = Get.put(LoginController());
    return Scaffold(
      body: Stack(
        children: [
          Stack(
            children: [
              Image.network('${baseURL}assets/img/login_bg_image.png'),
              Container(
                height: Get.height,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: FractionalOffset.topCenter,
                    end: FractionalOffset.bottomCenter,
                    colors: [
                      cBgColor(context).withValues(alpha: 0.0),
                      cBgColor(context).withValues(alpha: 0.1),
                      cBgColor(context),
                      cBgColor(context),
                      cBgColor(context),
                      cBgColor(context),
                      cBgColor(context),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 15,
                children: [
                  SizedBox(height: 150),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      GradientText(
                        appName,
                        gradient: cThemeGradient(context),
                        style: MyTextStyle.outfitBlack(size: 40).copyWith(height: 1),
                      ),
                      Text(tagLine.tr, style: MyTextStyle.outfitLight(color: cTextColor(context), size: 17)),
                      SizedBox(width: double.infinity),
                    ],
                  ),
                  SizedBox(height: 15),

                  LoginTextField(
                    placeholder: LKeys.enterYourEmail,
                    controller: controller.emailController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  LoginTextField(
                    placeholder: LKeys.enterPassword,
                    controller: controller.passwordController,
                    keyboardType: TextInputType.streetAddress,
                    obscureText: true,
                    onSubmitted: (value) => controller.loginWithEmail(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          Get.bottomSheet(
                            ForgetPasswordSheet(controller: controller),
                            barrierColor: Colors.black87,
                            isScrollControlled: true,
                            ignoreSafeArea: false,
                          );
                        },
                        child: Text(
                          LKeys.forgetPassword.tr,
                          style: MyTextStyle.outfitRegular(color: cLightText(context)),
                        ),
                      ),
                      SizedBox(width: 20),
                    ],
                  ),

                  MyTextButton(title: LKeys.logIn, bottomMargin: 10, onTap: controller.loginWithEmail),

                  InkWell(
                    child: Container(
                      height: 40,
                      alignment: Alignment.center,
                      color: cWhite(context).withValues(alpha: .05),
                      child: Text(LKeys.createAccount.tr, style: MyTextStyle.outfitRegular(color: cTextColor(context))),
                    ),
                    onTap: () {
                      Get.to(() => CreateAccountScreen(controller: controller));
                    },
                  ),

                  SizedBox(height: 10),

                  InkWell(
                    child: Container(
                      height: 40,
                      alignment: Alignment.center,
                      color: Colors.red.withOpacity(0.1),
                      child: Text("Developer Login (Bypass)", style: MyTextStyle.outfitBold(color: Colors.red)),
                    ),
                    onTap: () {
                      controller.bypassLogin();
                    },
                  ),

                  SizedBox(height: 1),

                  LoginBottom(controller: controller),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
