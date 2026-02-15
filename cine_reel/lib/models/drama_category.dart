import 'package:cine_reel/models/drama_model/drama.dart';

class DramaCategory {
  int? id;
  String? title;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Drama>? contents;

  DramaCategory({this.id, this.title, this.createdAt, this.updatedAt, this.contents});

  factory DramaCategory.fromJson(Map<String, dynamic> json) => DramaCategory(
    id: json["id"],
    title: json["title"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    contents: json["contents"] == null ? [] : List<Drama>.from(json["contents"]!.map((x) => Drama.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "contents": contents == null ? [] : List<dynamic>.from(contents!.map((x) => x.toJson())),
  };
}
