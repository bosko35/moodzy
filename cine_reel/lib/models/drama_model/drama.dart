class DramaModel {
  bool? status;
  String? message;
  Drama? data;

  DramaModel({this.status, this.message, this.data});

  factory DramaModel.fromJson(Map<String, dynamic> json) => DramaModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : Drama.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {"status": status, "message": message, "data": data?.toJson()};
}

class Drama {
  int? id;
  String? title;
  String? description;
  String? categoryIds;
  String? thumbnail;
  int? isHotSearch;
  int? isFeatured;
  int? isActive;
  int? episodeNumber;
  int? episodesCount;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Episode>? episodes;
  List<Drama>? moreLikeThis;

  Drama({
    this.id,
    this.title,
    this.description,
    this.categoryIds,
    this.thumbnail,
    this.isHotSearch,
    this.isFeatured,
    this.isActive,
    this.episodeNumber,
    this.episodesCount,
    this.createdAt,
    this.updatedAt,
    this.episodes,
    this.moreLikeThis,
  });

  factory Drama.fromJson(Map<String, dynamic> json) => Drama(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    categoryIds: json["category_ids"],
    thumbnail: json["thumbnail"],
    isHotSearch: json["is_hot_search"],
    isFeatured: json["is_featured"],
    isActive: json["is_active"],
    episodeNumber: json["episode_number"],
    episodesCount: json["episodes_count"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    episodes: json["episodes"] == null ? [] : List<Episode>.from(json["episodes"]!.map((x) => Episode.fromJson(x))),
    moreLikeThis: json["moreLikeThis"] == null
        ? []
        : List<Drama>.from(json["moreLikeThis"]!.map((x) => Drama.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "category_ids": categoryIds,
    "thumbnail": thumbnail,
    "is_hot_search": isHotSearch,
    "is_featured": isFeatured,
    "is_active": isActive,
    "episode_number": episodeNumber,
    "episodes_count": episodesCount,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "episodes": episodes == null ? [] : List<dynamic>.from(episodes!.map((x) => x.toJson())),
    "moreLikeThis": moreLikeThis == null ? [] : List<dynamic>.from(moreLikeThis!.map((x) => x.toJson())),
  };
}

class Episode {
  int? id;
  int? dramaId;
  int? episodeNumber;
  String? thumbnail;
  String? content;
  int? coins;
  int? likesCount;
  int? isLocked;
  DateTime? createdAt;
  DateTime? updatedAt;
  bool? isLiked;
  Drama? drama;

  Episode({
    this.id,
    this.dramaId,
    this.episodeNumber,
    this.thumbnail,
    this.content,
    this.coins,
    this.likesCount,
    this.isLocked,
    this.createdAt,
    this.updatedAt,
    this.isLiked,
    this.drama,
  });

  factory Episode.fromJson(Map<String, dynamic> json) => Episode(
    id: json["id"],
    dramaId: json["drama_id"],
    episodeNumber: json["episode_number"],
    thumbnail: json["thumbnail"],
    content: json["content"],
    coins: json["coins"],
    likesCount: json["likes_count"],
    isLocked: json["is_locked"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    isLiked: json["is_liked"],
    drama: json["drama"] == null ? null : Drama.fromJson(json["drama"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "drama_id": dramaId,
    "episode_number": episodeNumber,
    "thumbnail": thumbnail,
    "content": content,
    "coins": coins,
    "likes_count": likesCount,
    "is_locked": isLocked,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "is_liked": isLiked,
    "drama": drama?.toJson(),
  };
}
