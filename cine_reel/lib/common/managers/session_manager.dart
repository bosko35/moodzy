import 'dart:io';

import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/models/user_model/user_model.dart';
import 'package:get_storage/get_storage.dart';

class SessionManager {
  static var shared = SessionManager();
  var storage = GetStorage();

  /// Settings
  void setSettings(Settings settings) {
    storage.write("setting", settings);
  }

  Settings? getSettings() {
    var data = storage.read("setting");
    if (data is Map<String, dynamic>) {
      return Settings.fromJson(data);
    } else if (data is Settings) {
      return data;
    }
    return null;
  }

  String getBannerAdId() {
    return (Platform.isAndroid ? (getSettings()?.bannerIdAndroid) : (getSettings()?.bannerIdIos)) ?? '';
  }

  String getInterstitialAdId() {
    return (Platform.isAndroid ? (getSettings()?.interstitialAdAndroid) : (getSettings()?.interstitialAdIos)) ?? '';
  }

  String getRewardedAdId() {
    return (Platform.isAndroid ? (getSettings()?.rewardedIdAndroid) : (getSettings()?.rewardedIdIos)) ?? '';
  }

  bool isAdMobOn() {
    return (Platform.isAndroid ? (getSettings()?.admobAndroidStatus == 1) : (getSettings()?.admobIosStatus == 1));
  }

  /// User
  void setUser(User? obj) {
    storage.write("user", obj);
  }

  User? getUser() {
    var user = storage.read("user");
    if (user is User?) {
      return user;
    } else {
      return User.fromJson(user);
    }
  }

  void listenUser(Function(User? user) onListen) {
    storage.listenKey("user", (value) {
      User? user;
      if (value is User?) {
        user = value;
      } else {
        user = User.fromJson(value);
      }

      onListen(user);
    });
  }

  int? getUserId() {
    return getUser()?.id;
  }

  UserAuthToken? getAuthToken() {
    return getUser()?.userAuthToken;
  }

  /// Login
  bool isLoggedIn() {
    return storage.read('is_loggedIn') ?? false;
  }

  void setLogin(bool isLog) {
    storage.write('is_loggedIn', isLog);
  }

  /// Language
  void setLang(String langCode) {
    storage.write("lang", langCode);
  }

  String getLang() {
    return storage.read("lang") ?? getFallbackLang();
  }

  void setFallbackLang(String langCode) {
    storage.write("fallback_lang", langCode);
  }

  String getFallbackLang() {
    return storage.read("fallback_lang") ?? 'en';
  }

  void setLanguageSelectionDone(bool value) {
    storage.write("is_language_selection_done", value);
  }

  bool isLanguageSelectionDone() {
    return storage.read("is_language_selection_done") ?? false;
  }

  /// OnBoarding
  void setOnBoardingDone(bool value) {
    storage.write("is_on_boarding_done", value);
  }

  bool isOnBoardingDone() {
    return storage.read("is_on_boarding_done") ?? false;
  }

  /// Subscription
  void setSubscriptionDone(bool value) {
    storage.write("is_subscription_done", value);
  }

  bool isSubscriptionDone() {
    return storage.read("is_subscription_done") ?? false;
  }

  /// Auto Unlock On
  void setAutoUnlockOn(bool value) {
    storage.write("is_auto_unlock_on", value);
  }

  bool isAutoUnlockOn() {
    return storage.read("is_auto_unlock_on") ?? false;
  }

  /// Clear
  void clear() {
    storage.erase();
  }

  /// Generic Save
  Future<void> setValue(String storageKey, dynamic value) async {
    await storage.write(storageKey, value);
  }

  /// Generic Read
  dynamic getValue(String storageKey) {
    return storage.read(storageKey);
  }

  void listenValue(String storageKey, Function(dynamic value) onValue) {
    storage.listenKey(storageKey, onValue);
  }
}

extension AdTracking on SessionManager {
  static const _adsWatchedTodayKey = "ads_watched_today";
  static const _adsWatchedDateKey = "ads_watched_date";

  int getAdsWatchedToday() {
    final today = DateTime.now().toIso8601String().substring(0, 10); // yyyy-MM-dd
    final storedDate = storage.read(_adsWatchedDateKey);

    if (storedDate != today) {
      // reset counter when new day starts
      storage.write(_adsWatchedDateKey, today);
      storage.write(_adsWatchedTodayKey, 0);
      return 0;
    }

    return storage.read(_adsWatchedTodayKey) ?? 0;
  }

  void increaseAdsWatchedToday() {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final storedDate = storage.read(_adsWatchedDateKey);

    if (storedDate != today) {
      storage.write(_adsWatchedDateKey, today);
      storage.write(_adsWatchedTodayKey, 1);
    } else {
      int current = storage.read(_adsWatchedTodayKey) ?? 0;
      storage.write(_adsWatchedTodayKey, current + 1);
    }
  }
}
