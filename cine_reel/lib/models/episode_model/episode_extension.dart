import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/user_model/user_extension.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:get/get.dart';

extension EpisodeExtension on Episode {
  bool get isSaved => SessionManager.shared.getUser()?.getSavedEpisodeIdsList().contains(id ?? 0) ?? false;

  void saveToggle() {
    var user = SessionManager.shared.getUser();
    var newIds = (user?.getSavedEpisodeIdsList() ?? []);
    if (isSaved) {
      newIds.removeWhere((element) => element == id);
    } else {
      newIds.add(id ?? 0);
    }
    user?.savedEpisodeIds = newIds.join(',');
    SessionManager.shared.setUser(user);
  }

  RxBool get isUnlocked {
    WalletController controller = Get.find<WalletController>();
    return ((isLocked == 0) ||
            (SessionManager.shared.getUser()?.getUnlockedIdsList().contains(id ?? 0) ?? false) ||
            controller.isSubscribe.value)
        .obs;
  }
}
