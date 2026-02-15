import 'package:cine_reel/models/drama_model/drama.dart';

class DramasModel {
  bool? status;
  String? message;
  List<Drama>? data;

  DramasModel({this.status, this.message, this.data});

  factory DramasModel.fromJson(Map<String, dynamic> json) => DramasModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? [] : List<Drama>.from(json["data"]!.map((x) => Drama.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}
