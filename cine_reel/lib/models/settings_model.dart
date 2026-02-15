import 'drama_category.dart';

class SettingModel {
  bool? status;
  String? message;
  Settings? data;

  SettingModel({this.status, this.message, this.data});

  factory SettingModel.fromJson(Map<String, dynamic> json) => SettingModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Settings.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {"status": status, "message": message, "data": data?.toJson()};
}

class Settings {
  int? id;
  String? appName;
  int? episodeUnlockPrice;
  int? watchAdToGetCoins;
  int? watchAdPerDay;
  String? supportEmail;
  String? subscriptionViewFrequency;
  String? bannerIdAndroid;
  String? interstitialAdAndroid;
  String? bannerIdIos;
  String? interstitialAdIos;
  String? rewardedIdAndroid;
  String? rewardedIdIos;
  int? admobAndroidStatus;
  int? admobIosStatus;
  String? appStoreDownloadLink;
  String? playStoreDownloadLink;
  String? privacyPolicy;
  String? termsOfUse;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? itemBaseUrl;
  List<Language>? languages;
  List<OnBoarding>? onBoardings;
  List<DramaCategory>? categories;
  List<ReportReason>? reportReasons;
  List<CoinPack>? coinPacks;

  Settings({
    this.id,
    this.appName,
    this.episodeUnlockPrice,
    this.watchAdToGetCoins,
    this.watchAdPerDay,
    this.supportEmail,
    this.subscriptionViewFrequency,
    this.bannerIdAndroid,
    this.interstitialAdAndroid,
    this.bannerIdIos,
    this.interstitialAdIos,
    this.admobAndroidStatus,
    this.admobIosStatus,
    this.appStoreDownloadLink,
    this.playStoreDownloadLink,
    this.privacyPolicy,
    this.termsOfUse,
    this.createdAt,
    this.updatedAt,
    this.itemBaseUrl,
    this.languages,
    this.onBoardings,
    this.categories,
    this.reportReasons,
    this.rewardedIdAndroid,
    this.rewardedIdIos,
    this.coinPacks,
  });

  factory Settings.fromJson(Map<String, dynamic> json) => Settings(
    id: json["id"],
    appName: json["app_name"],
    episodeUnlockPrice: json["episode_unlock_price"],
    watchAdToGetCoins: json["watch_ad_to_get_coins"],
    watchAdPerDay: json["watch_ad_per_day"],
    supportEmail: json["support_email"],
    subscriptionViewFrequency: json["subscription_view_frequency"],
    bannerIdAndroid: json["banner_id_android"],
    interstitialAdAndroid: json["interstitial_id_android"],
    bannerIdIos: json["banner_id_ios"],
    interstitialAdIos: json["interstitial_id_ios"],
    admobAndroidStatus: json["admob_android_status"],
    admobIosStatus: json["admob_ios_status"],
    appStoreDownloadLink: json["app_store_download_link"],
    playStoreDownloadLink: json["play_store_download_link"],
    privacyPolicy: json["privacy_policy"],
    rewardedIdAndroid: json["rewarded_id_android"],
    rewardedIdIos: json["rewarded_id_ios"],
    termsOfUse: json["terms_of_use"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    itemBaseUrl: json["itemBaseUrl"],
    languages: json["languages"] == null
        ? []
        : List<Language>.from(json["languages"]!.map((x) => Language.fromJson(x))),
    onBoardings: json["onBoardings"] == null
        ? []
        : List<OnBoarding>.from(json["onBoardings"]!.map((x) => OnBoarding.fromJson(x))),
    categories: json["categories"] == null
        ? []
        : List<DramaCategory>.from(json["categories"]!.map((x) => DramaCategory.fromJson(x))),
    reportReasons: json["reportReasons"] == null
        ? []
        : List<ReportReason>.from(json["reportReasons"]!.map((x) => ReportReason.fromJson(x))),
    coinPacks: json["coinPacks"] == null
        ? []
        : List<CoinPack>.from(json["coinPacks"]!.map((x) => CoinPack.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "app_name": appName,
    "episode_unlock_price": episodeUnlockPrice,
    "watch_ad_to_get_coins": watchAdToGetCoins,
    "watch_ad_per_day": watchAdPerDay,
    "support_email": supportEmail,
    "subscription_view_frequency": subscriptionViewFrequency,
    "banner_id_android": bannerIdAndroid,
    "interstitial_id_android": interstitialAdAndroid,
    "banner_id_ios": bannerIdIos,
    "interstitial_id_ios": interstitialAdIos,
    "admob_android_status": admobAndroidStatus,
    "admob_ios_status": admobIosStatus,
    "app_store_download_link": appStoreDownloadLink,
    "play_store_download_link": playStoreDownloadLink,
    "privacy_policy": privacyPolicy,
    "terms_of_use": termsOfUse,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "itemBaseUrl": itemBaseUrl,
    "rewarded_id_android": rewardedIdAndroid,
    "rewarded_id_ios": rewardedIdIos,
    "languages": languages == null ? [] : List<dynamic>.from(languages!.map((x) => x.toJson())),
    "onBoardings": onBoardings == null ? [] : List<dynamic>.from(onBoardings!.map((x) => x.toJson())),
    "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toJson())),
    "reportReasons": reportReasons == null ? [] : List<dynamic>.from(reportReasons!.map((x) => x.toJson())),
    "coinPacks": coinPacks == null ? [] : List<dynamic>.from(coinPacks!.map((x) => x.toJson())),
  };
}

class Language {
  int? id;
  String? code;
  String? title;
  String? localizedTitle;
  String? csvFile;
  int? status;
  int? isDefault;
  DateTime? createdAt;
  DateTime? updatedAt;

  Language({
    this.id,
    this.code,
    this.title,
    this.localizedTitle,
    this.csvFile,
    this.status,
    this.isDefault,
    this.createdAt,
    this.updatedAt,
  });

  factory Language.fromJson(Map<String, dynamic> json) => Language(
    id: json["id"],
    code: json["code"],
    title: json["title"],
    localizedTitle: json["localized_title"],
    csvFile: json["csv_file"],
    status: json["status"],
    isDefault: json["is_default"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "code": code,
    "title": title,
    "localized_title": localizedTitle,
    "csv_file": csvFile,
    "status": status,
    "is_default": isDefault,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class OnBoarding {
  int? id;
  int? position;
  String? image;
  String? title;
  String? description;
  DateTime? createdAt;
  DateTime? updatedAt;

  OnBoarding({this.id, this.position, this.image, this.title, this.description, this.createdAt, this.updatedAt});

  factory OnBoarding.fromJson(Map<String, dynamic> json) => OnBoarding(
    id: json["id"],
    position: json["position"],
    image: json["image"],
    title: json["title"],
    description: json["description"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "position": position,
    "image": image,
    "title": title,
    "description": description,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class ReportReason {
  int? id;
  String? title;
  DateTime? createdAt;
  DateTime? updatedAt;

  ReportReason({this.id, this.title, this.createdAt, this.updatedAt});

  factory ReportReason.fromJson(Map<String, dynamic> json) => ReportReason(
    id: json["id"],
    title: json["title"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class CoinPack {
  int? id;
  int? coins;
  int? bonusCoins;
  dynamic price;
  String? playstoreProductId;
  String? appstoreProductId;
  int? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  CoinPack({
    this.id,
    this.coins,
    this.bonusCoins,
    this.price,
    this.playstoreProductId,
    this.appstoreProductId,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory CoinPack.fromJson(Map<String, dynamic> json) => CoinPack(
    id: json["id"],
    coins: json["coins"],
    bonusCoins: json["bonus_coins"],
    price: json["price"],
    playstoreProductId: json["playstore_product_id"],
    appstoreProductId: json["appstore_product_id"],
    isActive: json["is_active"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "coins": coins,
    "bonus_coins": bonusCoins,
    "price": price,
    "playstore_product_id": playstoreProductId,
    "appstore_product_id": appstoreProductId,
    "is_active": isActive,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
