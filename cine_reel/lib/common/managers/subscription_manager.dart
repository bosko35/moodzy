import 'dart:developer';
import 'dart:io';

import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SubscriptionManager {
  static var shared = SubscriptionManager();
  WalletController controller = Get.put(WalletController());

  SubscriptionManager() {
    initPlatformState();
  }

  Future<void> initPlatformState() async {
    PurchasesConfiguration configuration;
    if (Platform.isAndroid) {
      if (revenuecatAndroidApiKey.isNotEmpty) {
        configuration = PurchasesConfiguration(revenuecatAndroidApiKey);
        Purchases.setLogLevel(LogLevel.debug);
        await Purchases.configure(configuration);
      }
    } else if (Platform.isIOS) {
      if (revenuecatAppleApiKey.isNotEmpty) {
        configuration = PurchasesConfiguration(revenuecatAppleApiKey);
        Purchases.setLogLevel(LogLevel.debug);
        await Purchases.configure(configuration);
      }
    }

    await checkIsConfigured();
    await fetchOfferings();
    await subscriptionListener();
  }

  bool checkSubscription(CustomerInfo customerInfo) {
    if (customerInfo.latestExpirationDate == null || customerInfo.latestExpirationDate!.isEmpty) {
      controller.isSubscribe.value = false;
    } else {
      DateTime dt1 = DateTime.parse(customerInfo.latestExpirationDate ?? '').toLocal();
      DateTime dt2 = DateTime.now();
      Loggers.success('DATE : {$dt1 == $dt2}');
      if (dt1.compareTo(dt2) < 0) {
        controller.isSubscribe.value = false;
      }
      if (dt1.compareTo(dt2) > 0) {
        controller.isSubscribe.value = true;
      }
    }

    Loggers.success('✅ Subscription Status : ${controller.isSubscribe.value ? 'Active' : 'InActive'}');
    return controller.isSubscribe.value;
  }

  Future<void> subscriptionListener() async {
    try {
      Purchases.addCustomerInfoUpdateListener((customerInfo) async {
        checkSubscription(customerInfo);
      });
    } on PlatformException catch (e) {
      // Error fetching purchaser info
      log('RevenueCat Error : ${e.message.toString()}');
    }
  }

  Future<void> checkIsConfigured() async {
    controller.isPurchaseConfig.value = await Purchases.isConfigured;
  }

  Future<LogInResult> login(String appUserID) async {
    return await Purchases.logIn(appUserID);
  }

  Future<void> logOut() async {
    try {
      await Purchases.logOut();
    } on PlatformException catch (e) {
      Loggers.error("Logout error (safe to ignore if anonymous): ${e.message}");
    }
  }

  Future<bool?> restorePurchase() async {
    try {
      CustomerInfo restoredInfo = await Purchases.restorePurchases();

      return checkSubscription(restoredInfo);
      // ... check restored customerInfo to see if entitlement is now active
    } on PlatformException catch (e) {
      Loggers.error(e.message);
      return false;
      // Error restoring purchases
    }
  }

  Future<(Offering?, String?)> fetchOfferings() async {
    try {
      Offerings offerings = await Purchases.getOfferings();
      // Display current offering with offerings.current

      Offering? offering = offerings.current;

      controller.subscriptionPackages.value =
          offering?.availablePackages.where((element) => element.packageType != PackageType.custom).toList() ?? [];
      controller.coinPackages.value =
          offering?.availablePackages.where((element) => element.packageType == PackageType.custom).toList() ?? [];

      Loggers.success("Coins Packages: ${controller.coinPackages.length}");
      Loggers.success("Subscription Packages: ${controller.subscriptionPackages.length}");
      Loggers.success("Offer Packages: $controller.offerSubscription");
      return (offerings.current, null);
    } on PlatformException catch (e) {
      // Error restoring purchases
      Loggers.error(e.message);
      return (null, e.message);
    }
  }

  Future<bool?> checkSubscriptionStatus() async {
    try {
      CustomerInfo customerInfo = await Purchases.getCustomerInfo();
      return checkSubscription(customerInfo);
    } on PlatformException catch (e) {
      log(e.message.toString());
      // Error fetching purchaser info
    }
    return null;
  }

  Future<bool?> makePurchase(Package package) async {
    try {
      CustomerInfo customerInfo = (await Purchases.purchase(PurchaseParams.package(package))).customerInfo;
      return checkSubscription(customerInfo);
    } on PlatformException catch (e) {
      BaseController.share.showSnackBar(e.message ?? '', type: SnackBarType.error);
      Loggers.error("$e");
      return null;
    }
  }

  Future<CustomerInfo?> makePurchaseCoinPlan(Package package) async {
    try {
      CustomerInfo info = (await Purchases.purchase(PurchaseParams.package(package))).customerInfo;
      return info;
    } on PlatformException catch (e) {
      BaseController.share.showSnackBar(e.message ?? '', type: SnackBarType.error);
      Loggers.error("$e");
      return null;
    }
  }
}
