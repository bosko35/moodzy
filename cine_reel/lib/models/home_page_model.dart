import 'package:cine_reel/models/drama_category.dart';
import 'package:cine_reel/models/drama_model/drama.dart';

class HomePageModel {
  bool? status;
  String? message;
  HomePageData? data;

  HomePageModel({this.status, this.message, this.data});

  factory HomePageModel.fromJson(Map<String, dynamic> json) => HomePageModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : HomePageData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {"status": status, "message": message, "data": data?.toJson()};
}

class HomePageData {
  List<Drama>? featured;
  List<Drama>? trendingDrama;
  List<Drama>? newReleasedDrama;
  List<DramaCategory>? randomCategoryDrama;

  HomePageData({this.featured, this.trendingDrama, this.newReleasedDrama, this.randomCategoryDrama});

  factory HomePageData.fromJson(Map<String, dynamic> json) => HomePageData(
    featured: json["featured"] == null ? [] : List<Drama>.from(json["featured"]!.map((x) => Drama.fromJson(x))),
    trendingDrama: json["trendingDrama"] == null
        ? []
        : List<Drama>.from(json["trendingDrama"]!.map((x) => Drama.fromJson(x))),
    newReleasedDrama: json["newReleasedDrama"] == null
        ? []
        : List<Drama>.from(json["newReleasedDrama"]!.map((x) => Drama.fromJson(x))),
    randomCategoryDrama: json["randomCategoryDrama"] == null
        ? []
        : List<DramaCategory>.from(json["randomCategoryDrama"]!.map((x) => DramaCategory.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "featured": featured == null ? [] : List<dynamic>.from(featured!.map((x) => x.toJson())),
    "trendingDrama": trendingDrama == null ? [] : List<dynamic>.from(trendingDrama!.map((x) => x.toJson())),
    "newReleasedDrama": newReleasedDrama == null ? [] : List<dynamic>.from(newReleasedDrama!.map((x) => x.toJson())),
    "randomCategoryDrama": randomCategoryDrama == null
        ? []
        : List<dynamic>.from(randomCategoryDrama!.map((x) => x.toJson())),
  };
}
