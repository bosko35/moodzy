import 'package:cine_reel/models/drama_model/drama.dart';

class SearchPageModel {
  bool? status;
  String? message;
  SearchPageData? data;

  SearchPageModel({this.status, this.message, this.data});

  factory SearchPageModel.fromJson(Map<String, dynamic> json) => SearchPageModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : SearchPageData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {"status": status, "message": message, "data": data?.toJson()};
}

class SearchPageData {
  List<Drama>? hotSearch;
  List<Drama>? newArrivals;

  SearchPageData({this.hotSearch, this.newArrivals});

  factory SearchPageData.fromJson(Map<String, dynamic> json) => SearchPageData(
    hotSearch: json["hotSearch"] == null ? [] : List<Drama>.from(json["hotSearch"]!.map((x) => Drama.fromJson(x))),
    newArrivals: json["newArrivals"] == null
        ? []
        : List<Drama>.from(json["newArrivals"]!.map((x) => Drama.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "hotSearch": hotSearch == null ? [] : List<dynamic>.from(hotSearch!.map((x) => x.toJson())),
    "newArrivals": newArrivals == null ? [] : List<dynamic>.from(newArrivals!.map((x) => x.toJson())),
  };
}
