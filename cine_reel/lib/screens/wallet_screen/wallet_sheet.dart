import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/common/helpers/svg_icon.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/screens/subscription_screen/subscription_screen.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/models/package_wrapper.dart';

class WalletSheet extends StatelessWidget {
  final Episode? episode;
  final Function() onUnlock;

  const WalletSheet({super.key, this.episode, required this.onUnlock});

  @override
  Widget build(BuildContext context) {
    WalletController controller = Get.find<WalletController>();
    return Container(
      height: Get.height - 150,
      width: double.infinity,
      color: cBgColor(context),
      child: Obx(
        () => Column(
          children: [
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text('${LKeys.price.tr} : ', style: MyTextStyle.outfitLight(color: cTextColor(context))),
                      Text('${episode?.coins ?? 0}', style: MyTextStyle.outfitSemiBold(color: cTextColor(context))),
                      SizedBox(width: 10),
                      SvgIcon(iconName: MyImages.coin),
                    ],
                  ),
                  Row(
                    children: [
                      Text('${LKeys.wallet.tr} : ', style: MyTextStyle.outfitLight(color: cTextColor(context))),
                      Text('${controller.coins.value}', style: MyTextStyle.outfitSemiBold(color: cTextColor(context))),
                      SizedBox(width: 10),
                      SvgIcon(iconName: MyImages.coin),
                    ],
                  ),
                ],
              ),
            ),

            Divider(color: cWhite(context).withValues(alpha: 0.1)),

            Expanded(
              child: SingleChildScrollView(
                child: SafeArea(
                  top: false,
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      InkWell(
                        onTap: () {
                          Get.back();
                          controller.unlockEpisodeWithCoin(
                            episode: episode,
                            shouldShowSnackBar: true,
                            onUnlock: onUnlock,
                          );
                        },
                        child: MyCornerRadius(
                          radius: 8,
                          child: Container(
                            color: cWhite(context),
                            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                            child: FittedBox(
                              child: Row(
                                spacing: 10,
                                children: [
                                  SvgIcon(iconName: MyImages.icLock, width: 20, height: 20, color: cBlack(context)),

                                  Text(
                                    LKeys.unlockNow.tr,
                                    style: MyTextStyle.outfitRegular(size: 17, color: cBlack(context)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      AutoUnlockSection(controller: controller),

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
                      SizedBox(height: 10),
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
                      SizedBox(height: 10),
                      WatchAdCard(controller: controller),
                      SizedBox(height: 30),
                    ],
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

class AutoUnlockSection extends StatelessWidget {
  const AutoUnlockSection({super.key, required this.controller});

  final WalletController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => FittedBox(
        child: Row(
          children: [
            Checkbox(
              value: controller.isAutoUnlockOn.value,
              onChanged: controller.changeAutoUnlockOn,
              activeColor: cLightText(context),
              checkColor: cBgColor(context),
            ),

            Text(LKeys.autoUnlockNextEpisode.tr, style: MyTextStyle.outfitLight(color: cTextColor(context))),
          ],
        ),
      ),
    );
  }
}

class WatchAdCard extends StatelessWidget {
  final bool isGradient;
  final WalletController controller;

  const WatchAdCard({super.key, this.isGradient = false, required this.controller});

  @override
  Widget build(BuildContext context) {
    if (SessionManager.shared.isAdMobOn() == false || SessionManager.shared.getSettings()?.watchAdPerDay == 0) {
      return Container();
    }
    var rewardCoins = SessionManager.shared.getSettings()?.watchAdToGetCoins ?? 0;
    var textColor = isGradient ? cWhite(context) : cLightText(context);
    return InkWell(
      onTap: controller.watchAdAndGetCoin,
      child: Container(
        decoration: ShapeDecoration(
          shape: SmoothRectangleBorder(
            side: BorderSide(color: cWhite(context).withValues(alpha: 0.1), width: 1),
            borderRadius: SmoothBorderRadius(cornerRadius: 10, cornerSmoothing: cornerSmoothing),
          ),
          color: isGradient ? null : cSecondaryBG(context),
          gradient: isGradient ? cThemeGradient(context) : null,
        ),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        margin: EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          spacing: 15,
          children: [
            SvgIcon(iconName: MyImages.icAd, color: textColor),
            Text(
              LKeys.watch1VideoAdAndGetCoins.trParams({'coins': '$rewardCoins'}),
              style: MyTextStyle.outfitLight(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}

class CoinPlanCard extends StatelessWidget {
  final Package package;

  const CoinPlanCard({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    var coinPack = package.coinPack;
    return InkWell(
      onTap: () {
        var controller = Get.find<WalletController>();
        controller.purchaseCoinPlan(package);
      },
      child: Container(
        decoration: ShapeDecoration(
          shape: SmoothRectangleBorder(
            side: BorderSide(color: cWhite(context).withValues(alpha: 0.1), width: 1),
            borderRadius: SmoothBorderRadius(cornerRadius: 10, cornerSmoothing: cornerSmoothing),
          ),
          color: cSecondaryBG(context),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: SizedBox(
                height: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 5,
                      children: [
                        SvgIcon(iconName: MyImages.coin, height: 22, width: 22),
                        Text(
                          '${coinPack?.coins ?? 0}',
                          style: MyTextStyle.outfitRegular(size: 22, color: cTextColor(context)),
                        ),
                      ],
                    ),

                    if (coinPack?.bonusCoins != null && coinPack?.bonusCoins != 0) ...[
                      SizedBox(height: 1),
                      GradientText(
                        '+${coinPack?.bonusCoins} ${LKeys.bonus.tr}',
                        style: MyTextStyle.outfitLight(size: 15, color: cTextColor(context)),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            Container(
              height: 0.8,
              margin: EdgeInsets.only(bottom: 5),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [cSecondaryBG(context), cSubscriptionLightGrad(context), cSecondaryBG(context)],
                ),
              ),
            ),

            Text(
              package.storeProduct.priceString,
              style: MyTextStyle.outfitRegular(size: 16, color: cTextColor(context)),
            ),

            Container(height: 5),
          ],
        ),
      ),
    );
  }
}
