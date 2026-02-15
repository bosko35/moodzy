class UserModel {
  bool? status;
  String? message;
  User? data;

  UserModel({this.status, this.message, this.data});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : User.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {"status": status, "message": message, "data": data?.toJson()};
}

class User {
  int? id;
  String? fullname;
  String? profileImage;
  String? email;
  String? identity;
  String? savedDramaIds;
  String? savedEpisodeIds;
  String? unlockedEpisodeIds;
  int? coinWallet;
  int? shouldNotify;
  int? isBlocked;
  String? deviceType;
  String? loginType;
  String? deviceToken;
  DateTime? createdAt;
  DateTime? updatedAt;
  UserAuthToken? userAuthToken;

  User({
    this.id,
    this.fullname,
    this.profileImage,
    this.email,
    this.identity,
    this.savedDramaIds,
    this.savedEpisodeIds,
    this.unlockedEpisodeIds,
    this.coinWallet,
    this.shouldNotify,
    this.isBlocked,
    this.deviceType,
    this.loginType,
    this.deviceToken,
    this.createdAt,
    this.updatedAt,
    this.userAuthToken,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    fullname: json["fullname"],
    profileImage: json["profile_image"],
    email: json["email"],
    identity: json["identity"],
    savedDramaIds: json["saved_drama_ids"],
    savedEpisodeIds: json["saved_episode_ids"],
    unlockedEpisodeIds: json["unlocked_episode_ids"],
    coinWallet: json["coin_wallet"],
    shouldNotify: json["should_notify"],
    isBlocked: json["is_blocked"],
    deviceType: json["device_type"],
    loginType: json["login_type"],
    deviceToken: json["device_token"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    userAuthToken: json["user_auth_token"] == null ? null : UserAuthToken.fromJson(json["user_auth_token"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "fullname": fullname,
    "profile_image": profileImage,
    "email": email,
    "identity": identity,
    "saved_drama_ids": savedDramaIds,
    "saved_episode_ids": savedEpisodeIds,
    "unlocked_episode_ids": unlockedEpisodeIds,
    "coin_wallet": coinWallet,
    "should_notify": shouldNotify,
    "is_blocked": isBlocked,
    "device_type": deviceType,
    "login_type": loginType,
    "device_token": deviceToken,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "user_auth_token": userAuthToken?.toJson(),
  };
}

class UserAuthToken {
  int? id;
  int? userId;
  String? authToken;
  DateTime? createdAt;
  DateTime? updatedAt;

  UserAuthToken({this.id, this.userId, this.authToken, this.createdAt, this.updatedAt});

  factory UserAuthToken.fromJson(Map<String, dynamic> json) => UserAuthToken(
    id: json["id"],
    userId: json["user_id"],
    authToken: json["auth_token"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "auth_token": authToken,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}
