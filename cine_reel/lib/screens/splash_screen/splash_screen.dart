import 'package:cine_reel/screens/splash_screen/splash_screen_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashScreenController());
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(MyImages.appIcon, height: 140, width: 140),
            SizedBox(height: 20),
            Text(appName, style: MyTextStyle.outfitExtraBold(color: cWhite(context), size: 30)),
            SizedBox(height: 5),
            Text(tagLine.tr, style: MyTextStyle.outfitLight(color: cLightText(context), size: 18)),
          ],
        ),
      ),
    );
  }
}
