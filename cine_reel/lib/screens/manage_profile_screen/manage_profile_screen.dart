import 'dart:io';

import 'package:cine_reel/common/helpers/my_cached_image.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/common/helpers/my_text_field.dart';
import 'package:cine_reel/common/helpers/top_bar.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/models/user_model/user_extension.dart';
import 'package:cine_reel/screens/manage_profile_screen/manage_profile_screen_controller.dart';
import 'package:cine_reel/screens/profile_screen/widget/profile_option_card.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ManageProfileScreen extends StatelessWidget {
  const ManageProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ManageProfileScreenController controller = Get.put(ManageProfileScreenController());
    return Scaffold(
      body: Column(
        children: [
          TopBar(title: LKeys.manageProfile),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                spacing: 30,
                children: [
                  SizedBox(height: 0),
                  _ImageSection(controller, controller.chooseImage),
                  SizedBox(height: 0),
                  MyTextField(
                    placeholder: controller.user?.fullname ?? '',
                    heading: LKeys.fullName,
                    controller: controller.fullnameTextController,
                  ),

                  MyTextButton(title: LKeys.submit, onTap: controller.editProfile),

                  Column(
                    children: [
                      if (controller.user?.loginTypeEnum == LoginType.email)
                        ProfileOptionCard(
                          imageName: MyImages.icPassword,
                          title: LKeys.changePassword,
                          onTap: controller.openChangePasswordSheet,
                        ),
                      ProfileOptionCard(
                        imageName: MyImages.icRemoveAccount,
                        title: LKeys.deleteAccount,
                        onTap: controller.showDeleteAccountSheet,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageSection extends StatelessWidget {
  final ManageProfileScreenController controller;
  final Function()? onTap;

  const _ImageSection(this.controller, this.onTap);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SizedBox(
        height: (Get.width / 1.5) + 18,
        child: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            if (controller.selectedImage.value != null)
              MyCornerRadius(
                radius: 50,
                child: Image.file(
                  File(controller.selectedImage.value?.path ?? ''),
                  height: Get.width / 1.5,
                  width: Get.width / 1.5,
                  fit: BoxFit.cover,
                ),
              )
            else
              MyProfileCachedImage(
                height: Get.width / 1.5,
                width: Get.width / 1.5,
                imageUrl: controller.user?.profileImage,
                fullname: controller.user?.fullname ?? "N",
                cornerRadius: 50,
              ),

            Align(
              alignment: Alignment.bottomCenter,
              child: GestureDetector(
                onTap: onTap,
                child: FittedBox(
                  child: Container(
                    decoration: ShapeDecoration(shape: StadiumBorder(), color: cSecondaryBG(context)),
                    padding: EdgeInsets.symmetric(horizontal: 18),
                    height: 36,
                    alignment: Alignment.center,
                    child: Text(LKeys.change.tr, style: MyTextStyle.outfitRegular(color: cTextColor(context))),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
