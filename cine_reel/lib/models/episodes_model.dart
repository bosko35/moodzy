import 'package:cine_reel/models/drama_model/drama.dart';

class EpisodesModel {
  bool? status;
  String? message;
  List<Episode>? data;

  EpisodesModel({this.status, this.message, this.data});

  factory EpisodesModel.fromJson(Map<String, dynamic> json) => EpisodesModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Episode>.from(json["data"]!.map((x) => Episode.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}
