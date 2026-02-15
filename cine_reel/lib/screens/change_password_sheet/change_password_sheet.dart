import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/change_password_sheet/change_password_controller.dart';
import 'package:cine_reel/screens/login_screen/login_text_field.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChangePasswordSheet extends StatelessWidget {
  const ChangePasswordSheet({super.key});

  @override
  Widget build(BuildContext context) {
    ChangePasswordController controller = Get.put(ChangePasswordController());
    return Container(
      color: cBgColor(context),
      height: Get.height * 0.7,
      width: double.infinity,
      child: SafeArea(
        top: false,
        child: Column(
          spacing: 20,
          children: [
            Container(
              height: 3,
              width: 60,
              color: cDisableMenu(context).withValues(alpha: 0.5),
              margin: EdgeInsets.all(10),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(LKeys.changePassword.tr, style: MyTextStyle.outfitRegular(color: cTextColor(context), size: 20)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  spacing: 20,
                  children: [
                    SizedBox(height: 10),

                    LoginTextField(
                      controller: controller.oldPasswordTextController,
                      placeholder: LKeys.oldPassword,
                      obscureText: true,
                      horizontalMargin: 10,
                      heading: LKeys.oldPassword,
                    ),

                    LoginTextField(
                      controller: controller.newPasswordTextController,
                      placeholder: LKeys.newPassword,
                      obscureText: true,
                      horizontalMargin: 10,
                      heading: LKeys.newPassword,
                    ),

                    LoginTextField(
                      controller: controller.confirmPasswordTextController,
                      placeholder: LKeys.reEnterNewPassword,
                      obscureText: true,
                      horizontalMargin: 10,
                      heading: LKeys.reEnterNewPassword,
                    ),

                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),

            MyTextButton(title: LKeys.submit.tr, onTap: controller.changeThePassword),
          ],
        ),
      ),
    );
  }
}
