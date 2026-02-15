import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/dashboard_screen/widget/dashboard_top_bar.dart';
import 'package:cine_reel/screens/subscription_screen/subscription_screen.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_sheet.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WalletController controller = Get.find<WalletController>();
    return Obx(
      () => Stack(
        children: [
          Container(
            height: Get.height * 0.35,
            width: double.infinity,
            decoration: BoxDecoration(gradient: cSubscriptionGradient(context)),
          ),
          Column(
            children: [
              Column(
                children: [
                  DashboardTopBar(title: LKeys.coinWallet, opacity: 0.6),
                  SizedBox(height: 15),
                  Text(
                    '${controller.coins.value}',
                    style: MyTextStyle.outfitLight(color: cWhite(context), size: 45).copyWith(height: 1),
                  ),
                  Text(LKeys.balance.tr, style: MyTextStyle.outfitExtraBold(color: cWhite(context), size: 24)),
                ],
              ),

              Expanded(
                child: Container(
                  margin: EdgeInsets.only(top: 20),
                  padding: EdgeInsets.only(top: 20),
                  decoration: ShapeDecoration(
                    color: cBgColor(context),
                    shape: SmoothRectangleBorder(
                      borderRadius: SmoothBorderRadius(cornerRadius: 20, cornerSmoothing: cornerSmoothing),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      spacing: 10,
                      children: [
                        GridView.builder(
                          shrinkWrap: true,
                          primary: false,
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisExtent: 110,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                          ),
                          itemCount: controller.coinActivePackages.length,
                          itemBuilder: (context, index) {
                            return CoinPlanCard(package: controller.coinActivePackages[index]);
                          },
                        ),
                        AutoUnlockSection(controller: controller),
                        WatchAdCard(isGradient: true, controller: controller),

                        if (controller.isSubscribe.value)
                          Column(
                            children: [
                              Container(height: 1, decoration: BoxDecoration(gradient: cSubscriptionGradient(context))),
                              Container(
                                decoration: BoxDecoration(gradient: cSubscriptionGradient(context).withOpacity(0.2)),
                                padding: EdgeInsets.symmetric(vertical: 10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: 8,
                                  children: [
                                    Text(LKeys.youAre.tr, style: MyTextStyle.outfitMedium(color: cWhite(context))),
                                    GradientText(
                                      onlyPlusName,
                                      style: MyTextStyle.outfitBlack(size: 18),
                                      gradient: cSubscriptionGradient(context),
                                    ),
                                    Text(LKeys.member.tr, style: MyTextStyle.outfitMedium(color: cWhite(context))),
                                  ],
                                ),
                              ),
                              Container(height: 1, decoration: BoxDecoration(gradient: cSubscriptionGradient(context))),
                            ],
                          )
                        else
                          ListView.builder(
                            shrinkWrap: true,
                            primary: false,
                            padding: EdgeInsets.only(bottom: 30),

                            itemCount: controller.subscriptionPackages.length,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: EdgeInsets.only(bottom: 10),
                                child: SubscriptionPackageCard(package: controller.subscriptionPackages[index]),
                              );
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
