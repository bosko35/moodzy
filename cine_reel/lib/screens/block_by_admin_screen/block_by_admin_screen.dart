import 'package:cine_reel/common/extensions/color_extension.dart';
import 'package:cine_reel/common/helpers/my_text_button.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/manage_profile_screen/manage_profile_screen_controller.dart';
import 'package:cine_reel/screens/profile_screen/profile_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BlockedByAdminScreen extends StatelessWidget {
  const BlockedByAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ProfileScreenController controller = ProfileScreenController();
    ManageProfileScreenController manageProfileScreenController = ManageProfileScreenController();
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: cRed(context).withValues(alpha: 0.1),
            padding: const EdgeInsets.only(top: 70, bottom: 30, left: 20, right: 20),
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.error, color: cRed(context).withValues(alpha: 0.9), size: 50),
                  const SizedBox(height: 10),
                  Text(
                    LKeys.yourAccountBlocked.tr,
                    style: MyTextStyle.outfitBlack(size: 20, color: cRed(context).withValues(alpha: 0.9)),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(LKeys.yourAccountBlockedDisc.tr, style: MyTextStyle.outfitLight(color: cLightText(context))),
                  const SizedBox(height: 30),
                  InkWell(
                    onTap: controller.onHelpTap,
                    child: Text(
                      SessionManager.shared.getSettings()?.supportEmail ?? '',
                      style: MyTextStyle.outfitSemiBold(size: 18),
                    ),
                  ),
                  const Spacer(),

                  MyTextButton(
                    title: LKeys.deleteAccount,
                    onTap: manageProfileScreenController.showDeleteAccountSheet,
                    horizontalMargin: 0,
                    bgGradient: cRed(context).toGradient(),
                    foreGroundColor: cWhite(context),
                    bottomMargin: 5,
                  ),

                  MyTextButton(
                    title: LKeys.logOut,
                    onTap: controller.showLogOutSheet,
                    horizontalMargin: 0,
                    bgGradient: Colors.transparent.toGradient(),
                    foreGroundColor: cWhite(context),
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
