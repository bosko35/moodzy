import 'package:cine_reel/common/api_services/drama_service.dart';
import 'package:cine_reel/common/api_services/user_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/haptic_manager.dart';
import 'package:cine_reel/common/managers/my_debouncer.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/common/managers/share_manager.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/drama_model/drama_extension.dart';
import 'package:cine_reel/models/user_model/user_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DramaScreenController extends BaseController {
  Rx<Drama> drama;

  DramaScreenController(this.drama);

  @override
  void onReady() {
    fetchDramaDetail();
    super.onReady();
  }

  void fetchDramaDetail() async {
    startLoading(showLoader: false);
    var data = (await DramaService.shared.fetchDramaDetails(dramaId: drama.value.id ?? 0)).data;
    if (data != null) {
      drama.value = data;
    }
    stopLoading();
  }

  void onSaved() {
    FocusManager.instance.primaryFocus?.unfocus();

    HapticManager.shared.light();

    drama.update((val) {
      val?.saveToggle();
    });
    drama.refresh();

    MyDebouncer.shared.run(() async {
      await UserService.shared.editProfile(savedDramaIds: SessionManager.shared.getUser()?.getSavedDramaIdsList());
    });
  }

  void shareDrama() {
    ShareManager.shared.shareTheContent(key: ShareKeys.drama, value: drama.value.id ?? 0);
  }
}
