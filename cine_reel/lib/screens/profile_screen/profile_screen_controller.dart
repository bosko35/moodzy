import 'package:cine_reel/common/api_services/user_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/firebase_notification_manager.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/my_debouncer.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/user_model/user_model.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreenController extends BaseController {
  Rx<User> user = (SessionManager.shared.getUser() ?? User()).obs;
  RxBool isNotificationOn = false.obs;

  @override
  void onReady() {
    isNotificationOn.value = user.value.shouldNotify == 1;
    super.onReady();
  }

  void refreshUser() {
    user.value = SessionManager.shared.getUser() ?? User();
  }

  void onNotificationChange(bool value) {
    isNotificationOn.value = value;

    MyDebouncer.shared.run(() {
      UserService.shared.editProfile(shouldNotify: value);
      if (value) {
        FirebaseNotificationManager.shared.subscribeToTopic(notificationTopic);
      } else {
        FirebaseNotificationManager.shared.unsubscribeToTopic(notificationTopic);
      }
    });
  }

  void onHelpTap() {
    _mail(toAddress: SessionManager.shared.getSettings()?.supportEmail ?? '');
  }

  Future<bool> _mail({
    String toAddress = "",
    String subject = "",
    String body = "",
    LaunchMode mode = LaunchMode.platformDefault,
  }) async {
    try {
      return await launchUrl(
        Uri(
          scheme: 'mailto',
          path: toAddress,
          query: _encodeQueryParameters(<String, String>{'subject': subject, 'body': body}),
        ),
        mode: mode,
      );
    } catch (e) {
      Loggers.error(e.toString());
      return false;
    }
  }

  String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  void showLogOutSheet() {
    showConfirmSheet(title: LKeys.areYouSure, desc: LKeys.logOutDesc, buttonTitle: LKeys.logOut, onTap: logout);
  }

  void logout() async {
    startLoading();
    await UserService.shared.logout((error) {
      stopLoading();
    });
    stopLoading();
    clearSession();

    firebase.FirebaseAuth.instance.signOut();
  }
}
