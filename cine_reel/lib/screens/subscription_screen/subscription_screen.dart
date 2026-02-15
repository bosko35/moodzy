import 'dart:io';

import 'package:cine_reel/common/helpers/gradient_icon.dart';
import 'package:cine_reel/common/helpers/gradient_text.dart';
import 'package:cine_reel/common/helpers/my_corner_radius.dart';
import 'package:cine_reel/common/helpers/xmark_button.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:cine_reel/utilities/my_images.dart';
import 'package:cine_reel/utilities/my_text_style.dart';
import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WalletController controller = Get.find<WalletController>();
    return Container(
      color: cBgColor(context),
      height: double.infinity,
      child: SafeArea(
        child: Obx(
          () => Stack(
            alignment: Alignment.topRight,
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    GradientIcon(
                      height: 100,
                      width: 100,
                      iconName: MyImages.appIcon,
                      isSVG: false,
                      gradient: cSubscriptionGradient(context),
                    ),
                    GradientText(
                      appPlusName,
                      gradient: cSubscriptionGradient(context),
                      style: MyTextStyle.outfitExtraBold(size: 40),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 60),
                      child: Text(
                        LKeys.subscribeToPlusAndEnjoy.tr,
                        style: MyTextStyle.outfitRegular(size: 18, color: cLightText(context)),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    Container(
                      height: 1,
                      margin: EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            cSubscriptionLightGrad(context),
                            cSubscriptionLightGrad(context),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),

                    _FeatureCard(LKeys.unlockAllEpisodesOfAnySeries),
                    _FeatureCard(LKeys.adFreeSmoothExperience),
                    _FeatureCard(LKeys.watchContentInAnySpeed),
                    SizedBox(height: 20),
                    ListView.builder(
                      shrinkWrap: true,
                      primary: false,
                      padding: EdgeInsets.all(0),
                      itemCount: controller.subscriptionPackages.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: SubscriptionPackageCard(package: controller.subscriptionPackages[index]),
                        );
                      },
                    ),
                    SizedBox(height: 50),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        LKeys.theSubscriptionsRenewsAutomatically.trParams({
                          'storeName': Platform.isAndroid ? 'Play Store' : 'App Store',
                        }),
                        style: MyTextStyle.outfitLight(size: 12, color: cLightText(context).withValues(alpha: 0.5)),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              XmarkButton(
                onTap: () {
                  SessionManager.shared.setSubscriptionDone(true);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SubscriptionPackageCard extends StatelessWidget {
  final Package? package;
  final EdgeInsets? padding;

  const SubscriptionPackageCard({super.key, this.padding, required this.package});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (package != null) {
          var controller = Get.find<WalletController>();
          controller.purchaseSubscription(package!);
        }
      },
      child: Padding(
        padding: padding ?? EdgeInsets.symmetric(horizontal: 20),
        child: MyCornerRadius(
          radius: 10,
          child: Container(
            decoration: BoxDecoration(gradient: cSubscriptionGradient(context)),
            padding: EdgeInsets.all(8).copyWith(left: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LKeys.unlockAllEpisodesNow.tr,
                  style: MyTextStyle.outfitSemiBold(size: 18, color: cSubscriptionBrown(context)),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${LKeys.subscribe.tr} ${description.tr}',
                            style: MyTextStyle.outfitLight(size: 14, color: cSubscriptionBrown(context)),
                          ),

                          Container(
                            height: 1,
                            width: 150,
                            margin: EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [cSubscriptionBrown(context), cSubscriptionBrown(context), Colors.transparent],
                              ),
                            ),
                          ),

                          Text(
                            LKeys.cancelAnytime.tr,
                            style: MyTextStyle.outfitRegular(
                              size: 13,
                              color: cSubscriptionBrown(context),
                            ).copyWith(height: 1),
                          ),
                          Text(
                            LKeys.autoRenews.tr,
                            style: MyTextStyle.outfitRegular(size: 13, color: cSubscriptionBrown(context)),
                          ),
                          SizedBox(height: 5),
                        ],
                      ),
                    ),

                    SizedBox(
                      width: 160,
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(vertical: 7),
                            width: double.infinity,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: cWhite(context).withValues(alpha: 0.25),
                              border: Border(
                                top: BorderSide(color: cWhite(context).withValues(alpha: 0.5)),
                                right: BorderSide(color: cWhite(context).withValues(alpha: 0.5)),
                                left: BorderSide(color: cWhite(context).withValues(alpha: 0.5)),
                              ),
                              borderRadius: SmoothBorderRadius.only(
                                topLeft: SmoothRadius(cornerRadius: 8, cornerSmoothing: cornerSmoothing),
                                topRight: SmoothRadius(cornerRadius: 8, cornerSmoothing: cornerSmoothing),
                              ),
                            ),
                            child: Text(
                              offeredPrice,
                              style: MyTextStyle.outfitMedium(size: 14, color: cSubscriptionBrown(context)),
                            ),
                          ),
                          Container(
                            width: double.infinity,
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(vertical: 7),

                            decoration: BoxDecoration(
                              color: cSubscriptionBrown(context),
                              borderRadius: SmoothBorderRadius.only(
                                bottomLeft: SmoothRadius(cornerRadius: 8, cornerSmoothing: cornerSmoothing),
                                bottomRight: SmoothRadius(cornerRadius: 8, cornerSmoothing: cornerSmoothing),
                              ),
                            ),
                            child: Text(
                              mainPrice,
                              style: MyTextStyle.outfitSemiBold(size: 17, color: cWhite(context)),
                              maxLines: 1,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String get description {
    if (package?.packageType case PackageType.lifetime) {
      return LKeys.lifetime;
    } else if (package?.packageType case PackageType.annual) {
      return LKeys.annually;
    } else if (package?.packageType case PackageType.monthly) {
      return LKeys.monthly.tr;
    } else if (package?.packageType case PackageType.weekly) {
      return LKeys.weekly.tr;
    }
    return '';
  }

  String get mainPrice {
    if (package?.packageType case PackageType.lifetime) {
      return LKeys.lifetime;
    } else if (package?.packageType case PackageType.annual) {
      return '${package?.storeProduct.priceString} / ${LKeys.year.tr} erdlkjsnlkdj ns';
    } else if (package?.packageType case PackageType.monthly) {
      return '${package?.storeProduct.priceString} / ${LKeys.month.tr}';
    } else if (package?.packageType case PackageType.weekly) {
      return '${package?.storeProduct.priceString} / ${LKeys.week.tr}';
    }
    return '';
  }

  String _getCurrencySymbol() {
    final format = NumberFormat.simpleCurrency(name: package?.storeProduct.currencyCode ?? '');
    return format.currencySymbol;
  }

  String get offeredPrice {
    if (package?.packageType case PackageType.lifetime) {
      return LKeys.lifetime;
    } else if (package?.packageType case PackageType.annual) {
      return '${LKeys.only.tr} ${_getCurrencySymbol()}${((package?.storeProduct.price ?? 0) / 12).toStringAsFixed(2)} / ${LKeys.month.tr}';
    } else if (package?.packageType case PackageType.monthly) {
      return '${LKeys.only.tr} ${_getCurrencySymbol()}${((package?.storeProduct.price ?? 0) / 4).toStringAsFixed(2)} / ${LKeys.week.tr}';
    } else if (package?.packageType case PackageType.weekly) {
      return '${LKeys.only.tr} ${_getCurrencySymbol()}${((package?.storeProduct.price ?? 0) / 7).toStringAsFixed(2)} / ${LKeys.day.tr}';
    }
    return '';
  }
}

class _FeatureCard extends StatelessWidget {
  final String feature;

  const _FeatureCard(this.feature);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 60, right: 30, bottom: 10),
      child: Row(
        children: [
          GradientIcon(
            iconName: MyImages.icCheckCircleFill,
            width: 20,
            height: 20,
            gradient: cSubscriptionGradient(context),
          ),

          SizedBox(width: 10),
          Expanded(
            child: Text(feature.tr, style: MyTextStyle.outfitLight(size: 16, color: cLightText(context))),
          ),
        ],
      ),
    );
  }
}
