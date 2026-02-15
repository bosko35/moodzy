import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_back_button.dart';
import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/login_screen/login_bottom.dart';
import 'package:cine_reel/screens/login_screen/login_controller.dart';
import 'package:cine_reel/screens/login_screen/login_text_field.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateAccountScreen extends StatelessWidget {
  final LoginController controller;

  const CreateAccountScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            spacing: 15,
            children: [
              Row(children: [MyBackButton(), Spacer()]),

              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GradientText(
                    appName,
                    gradient: cThemeGradient(context),
                    style: MyTextStyle.outfitBlack(size: 40).copyWith(height: 1),
                  ),
                  Text(tagLine.tr, style: MyTextStyle.outfitLight(color: cLightText(context), size: 17)),
                  SizedBox(width: double.infinity),
                ],
              ),

              Text(
                LKeys.completeRegistration.tr,
                style: MyTextStyle.outfitMedium(size: 22, color: cTextColor(context)),
              ),
              SizedBox(height: 1),
              LoginTextField(
                controller: controller.fullNameController,
                placeholder: LKeys.enterFullName,
                keyboardType: TextInputType.name,
              ),
              LoginTextField(
                controller: controller.emailController,
                placeholder: LKeys.enterYourEmail,
                keyboardType: TextInputType.emailAddress,
              ),
              LoginTextField(
                controller: controller.passwordController,
                placeholder: LKeys.enterPassword,
                obscureText: true,
              ),
              LoginTextField(
                controller: controller.confirmPasswordController,
                placeholder: LKeys.reTypePassword,
                obscureText: true,
                onSubmitted: (value) => controller.registerMail(),
              ),
              SizedBox(height: 1),
              MyTextButton(
                title: LKeys.register,
                onTap: () {
                  controller.registerMail();
                },
              ),

              LoginBottom(controller: controller),
            ],
          ),
        ),
      ),
    );
  }
}
