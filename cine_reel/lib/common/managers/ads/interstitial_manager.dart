import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class InterstitialManager {
  static var shared = InterstitialManager();

  InterstitialAd? interstitialAd;

  WalletController walletController = Get.find();

  InterstitialManager() {
    if (SessionManager.shared.isAdMobOn() && !walletController.isSubscribe.value) {
      loadAd();
    }
  }

  void loadAd() {
    if (!SessionManager.shared.isAdMobOn() && walletController.isSubscribe.value) return;

    InterstitialAd.load(
      adUnitId: SessionManager.shared.getInterstitialAdId(),
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        // Called when an ad is successfully received.
        onAdLoaded: (ad) {
          ad.fullScreenContentCallback = FullScreenContentCallback(
            // Called when the ad showed the full screen content.
            onAdShowedFullScreenContent: (ad) {},
            // Called when an impression occurs on the ad.
            onAdImpression: (ad) {},
            // Called when the ad failed to show full screen content.
            onAdFailedToShowFullScreenContent: (ad, err) {
              // Dispose the ad here to free resources.
              ad.dispose();
            },
            // Called when the ad dismissed full screen content.
            onAdDismissedFullScreenContent: (ad) {
              // Dispose the ad here to free resources.
              ad.dispose();
              loadAd();
            },
            // Called when a click is recorded for an ad.
            onAdClicked: (ad) {},
          );

          Loggers.success('$ad loaded.');
          // Keep a reference to the ad so you can show it later.
          interstitialAd = ad;
          // _interstitialAd?.show();
        },
        // Called when an ad request failed.
        onAdFailedToLoad: (LoadAdError error) {
          Loggers.error('InterstitialAd failed to load: $error');
        },
      ),
    );
  }

  void showAd() {
    if (SessionManager.shared.isAdMobOn() && !walletController.isSubscribe.value) {
      Loggers.success("AD: $interstitialAd");
      interstitialAd?.show();
    }
  }
}
