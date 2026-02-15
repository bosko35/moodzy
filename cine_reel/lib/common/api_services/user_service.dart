import 'dart:io';

import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/models/status_message_model.dart';
import 'package:cine_reel/models/user_model/user_model.dart';
import 'package:cine_reel/utilities/params.dart';
import 'package:cine_reel/utilities/web_service.dart';
import 'package:image_picker/image_picker.dart';

import 'api_service.dart';

class UserService {
  static var shared = UserService();

  Future<UserModel> registerUser({
    String? name,
    required String identity,
    String? email,
    required String deviceToken,
    required LoginType loginType,
    required Function() onError,
  }) {
    return ApiService.shared.call(
      url: WebService.user.register,
      param: {
        Params.identity: identity,
        Params.email: email,
        Params.fullname: name,
        Params.deviceToken: deviceToken,
        Params.loginType: loginType.value,
        Params.deviceType: Platform.isAndroid ? DeviceType.android.value : DeviceType.iOS.value,
      },
      fromJson: UserModel.fromJson,
      onError: (error) {
        onError();
      },
    );
  }

  Future<UserModel> editProfile({
    String? fullname,
    XFile? profileImage,
    bool? shouldNotify,
    List<int>? savedEpisodeIds,
    List<int>? savedDramaIds,
  }) async {
    var userModel = await ApiService.shared.multiPartCallApi(
      url: WebService.user.edit,
      param: {
        Params.fullname: fullname,
        if (savedEpisodeIds != null) Params.savedEpisodeIds: savedEpisodeIds.join(','),
        if (shouldNotify != null) Params.shouldNotify: shouldNotify == true ? 1 : 0,
        if (savedDramaIds != null) Params.savedDramaIds: savedDramaIds.join(','),
        Params.userId: SessionManager.shared.getUserId(),
      },
      fromJson: UserModel.fromJson,
      filesMap: {
        Params.profileImage: [profileImage],
      },
    );
    if (userModel.data != null) {
      SessionManager.shared.setUser(userModel.data);
    }

    return userModel;
  }

  Future<UserModel> fetchProfileDetail() async {
    var userModel = await ApiService.shared.call(
      url: WebService.user.fetchProfileDetail,
      param: {Params.userId: SessionManager.shared.getUserId()},
      fromJson: UserModel.fromJson,
    );

    SessionManager.shared.setUser(userModel.data);

    return userModel;
  }

  Future<UserModel> addCoinsToWallet({required int coins}) async {
    var userModel = await ApiService.shared.call(
      url: WebService.user.addCoinsToWallet,
      param: {Params.userId: SessionManager.shared.getUserId(), Params.coins: coins},
      fromJson: UserModel.fromJson,
    );

    if (userModel.data != null) {
      var user = SessionManager.shared.getUser();
      user?.coinWallet = userModel.data?.coinWallet;
      SessionManager.shared.setUser(user);
    }

    return userModel;
  }

  Future<UserModel> buyCoins({required CoinPack? coinPack, required int purchasedAt}) async {
    var userModel = await ApiService.shared.call(
      url: WebService.user.buyCoins,
      param: {
        Params.userId: SessionManager.shared.getUserId(),
        Params.coinPackageId: coinPack?.id,
        Params.purchasedAt: purchasedAt,
      },
      fromJson: UserModel.fromJson,
    );

    if (userModel.data != null) {
      var user = SessionManager.shared.getUser();
      user?.coinWallet = userModel.data?.coinWallet;
      SessionManager.shared.setUser(user);
    }

    return userModel;
  }

  Future<StatusMessageModel> logout(Function(String? error)? onError) async {
    var userModel = await ApiService.shared.call(
      url: WebService.user.logout,
      param: {Params.userId: SessionManager.shared.getUserId()},
      fromJson: StatusMessageModel.fromJson,
      onError: onError,
    );
    return userModel;
  }

  Future<StatusMessageModel> deleteAccount() async {
    var userModel = await ApiService.shared.call(
      url: WebService.user.deleteAccount,
      param: {Params.userId: SessionManager.shared.getUserId()},
      fromJson: StatusMessageModel.fromJson,
    );
    return userModel;
  }
}
