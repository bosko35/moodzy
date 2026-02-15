import 'package:cine_reel/common/api_services/episode_service.dart';
import 'package:cine_reel/common/api_services/user_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/ads/rewarded_ad_manager.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/common/managers/subscription_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/models/status_message_model.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class WalletController extends BaseController {
  Rx<int> coins = (SessionManager.shared.getUser()?.coinWallet ?? 0).obs;
  RxList<Package> subscriptionPackages = RxList();
  RxList<Package> coinPackages = RxList();
  RxBool isAutoUnlockOn = SessionManager.shared.isAutoUnlockOn().obs;

  Package? get offerSubscription {
    return subscriptionPackages.firstWhereOrNull((p0) => p0.packageType == PackageType.annual);
  }

  List<Package> get coinActivePackages {
    return coinPackages.where((package) => package.coinPack?.isActive == 1).toList();
  }

  RxBool isSubscribe = false.obs;
  RxBool isPurchaseConfig = false.obs;

  @override
  void onReady() {
    SessionManager.shared.listenUser((user) {
      coins.value = user?.coinWallet ?? 0;
    });
    super.onReady();
  }

  void addCoinsToWallet(int coins) {
    UserService.shared.addCoinsToWallet(coins: coins);
  }

  void unlockEpisodeWithCoin({Episode? episode, bool shouldShowSnackBar = false, required Function() onUnlock}) async {
    if (coins.value >= (episode?.coins ?? 0)) {
      if (shouldShowSnackBar) {
        startLoading();
      }
      StatusMessageModel model = await EpisodeService.shared.unlockEpisodeWithCoin(episodeId: episode?.id ?? 0);
      stopLoading();
      if (model.status == true) {
        onUnlock();
        var user = SessionManager.shared.getUser();
        user?.unlockedEpisodeIds = '${user.unlockedEpisodeIds},${episode?.id}';
        user?.coinWallet = (user.coinWallet ?? 0) - (episode?.coins ?? 0);
        SessionManager.shared.setUser(user);
      }
    } else {
      Loggers.error(LKeys.pleaseAddCoinsToWallet.tr);
      if (shouldShowSnackBar) {
        showSnackBar(LKeys.pleaseAddCoinsToWallet);
      }
    }
  }

  void purchaseSubscription(Package package) async {
    startLoading();
    isSubscribe.value = (await SubscriptionManager.shared.makePurchase(package)) ?? false;

    stopLoading();
    if (Get.isBottomSheetOpen == true && isSubscribe.value) {
      Get.back();
    }
  }

  void restoreSubscription() async {
    startLoading();
    isSubscribe.value = (await SubscriptionManager.shared.restorePurchase()) ?? false;

    stopLoading();
    if (Get.isBottomSheetOpen == true && isSubscribe.value) {
      Get.back();
    }
  }

  void purchaseCoinPlan(Package package) async {
    startLoading();
    var customerInfo = await SubscriptionManager.shared.makePurchaseCoinPlan(package);
    var coinPack = package.coinPack;
    if (customerInfo != null) {
      String isoTime = customerInfo.nonSubscriptionTransactions.last.purchaseDate;
      DateTime dt = DateTime.parse(isoTime);
      int millis = dt.millisecondsSinceEpoch;
      await UserService.shared.buyCoins(coinPack: coinPack, purchasedAt: millis);
    }
    stopLoading();
  }

  void changeAutoUnlockOn(bool? value) {
    SessionManager.shared.setAutoUnlockOn(value ?? false);
    isAutoUnlockOn.value = value ?? false;
  }

  void watchAdAndGetCoin() {
    var rewardCoins = SessionManager.shared.getSettings()?.watchAdToGetCoins ?? 0;
    var dailyLimit = SessionManager.shared.getSettings()?.watchAdPerDay ?? 0;

    var adsWatchedToday = SessionManager.shared.getAdsWatchedToday();

    if (adsWatchedToday >= dailyLimit && dailyLimit != -1) {
      showSnackBar(LKeys.youHaveReachedTheDailyLimit.trParams({'limit': '$dailyLimit'}), type: SnackBarType.error);
      return;
    }

    showConfirmSheet(
      title: LKeys.watch1VideoAdAndGetCoins.trParams({'coins': '$rewardCoins'}),
      desc: LKeys.watch1VideoAdAndGetCoinsDesc.trParams({'coins': '$rewardCoins'}),
      buttonTitle: LKeys.watchAd,
      onTap: () {
        RewardedAdManager.shared.showAd(() {
          addCoinsToWallet(rewardCoins);
          SessionManager.shared.increaseAdsWatchedToday(); // ✅ track ad
        });
      },
    );
  }
}

extension Plan on Package {
  CoinPack? get coinPack {
    return SessionManager.shared.getSettings()?.coinPacks?.firstWhereOrNull(
      (element) =>
          element.appstoreProductId == storeProduct.identifier || element.playstoreProductId == storeProduct.identifier,
    );
  }
}
