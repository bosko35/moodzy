import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/firebase_notification_manager.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/common/managers/share_manager.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/screens/drama_screen/drama_screen.dart';
import 'package:cine_reel/screens/episode_screen/episode_screen.dart';
import 'package:cine_reel/screens/subscription_screen/subscription_screen.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:get/get.dart';

class DashboardController extends BaseController {
  RxInt selectedScreen = 0.obs;

  @override
  void onInit() {
    FirebaseNotificationManager.shared;
    ShareManager.shared.listen((key, value) {
      switch (key) {
        case ShareKeys.episode:
          Get.to(() => EpisodeScreen(id: value), preventDuplicates: false);
        case ShareKeys.drama:
          Get.to(() => DramaScreen(drama: Drama(id: value)), preventDuplicates: false);
      }
    });

    var frequency = SessionManager.shared.getSettings()?.subscriptionViewFrequency ?? '';
    WalletController walletController = Get.find<WalletController>();
    if (walletController.isSubscribe.value == false) {
      if (frequency == 'everytime' || (frequency == 'once' && SessionManager.shared.isSubscriptionDone() == false)) {
        Future.delayed(Duration(milliseconds: 1000), () {
          Get.bottomSheet(SubscriptionScreen(), isScrollControlled: true, ignoreSafeArea: false);
        });
      }
    }
    super.onInit();
  }
}
