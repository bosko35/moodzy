import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class RewardedAdManager {
  static var shared = RewardedAdManager();

  RewardedAd? rewardedAd;

  RewardedAdManager() {
    if (SessionManager.shared.isAdMobOn()) {
      loadAd();
    }
  }

  void loadAd() {
    if (!SessionManager.shared.isAdMobOn()) return;

    RewardedAd.load(
      adUnitId: SessionManager.shared.getRewardedAdId(),
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (RewardedAd ad) {
          // Called when an ad is successfully received.
          debugPrint('Ad was loaded.');
          // Keep a reference to the ad so you can show it later.
          rewardedAd = ad;

          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdShowedFullScreenContent: (ad) {
              // Called when the ad showed the full screen content.
              debugPrint('Ad showed full screen content.');
            },
            onAdFailedToShowFullScreenContent: (ad, err) {
              // Called when the ad failed to show full screen content.
              debugPrint('Ad failed to show full screen content with error: $err');
              // Dispose the ad here to free resources.
              ad.dispose();
              loadAd();
            },
            onAdDismissedFullScreenContent: (ad) {
              // Called when the ad dismissed full screen content.
              debugPrint('Ad was dismissed.');
              // Dispose the ad here to free resources.
              ad.dispose();
              loadAd();
            },
            onAdImpression: (ad) {
              // Called when an impression occurs on the ad.
              debugPrint('Ad recorded an impression.');
            },
            onAdClicked: (ad) {
              // Called when a click is recorded for an ad.
              debugPrint('Ad was clicked.');
            },
          );
        },
        onAdFailedToLoad: (LoadAdError error) {
          // Called when an ad request failed.
          debugPrint('Ad failed to load with error: $error');
        },
      ),
    );
  }

  void showAd(VoidCallback grantReward) {
    Loggers.success("AD: $rewardedAd");
    if (SessionManager.shared.isAdMobOn()) {
      rewardedAd?.show(
        onUserEarnedReward: (ad, reward) {
          Loggers.success("Add Reward");
          grantReward();
        },
      );
    }
  }
}
