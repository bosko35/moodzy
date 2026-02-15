import 'package:cine_reel/common/api_services/episode_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/drama_model/drama.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/models/status_message_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ReportScreenController extends BaseController {
  final Episode? episode;
  final Drama? drama;
  Rx<ReportReason?> selectedReport = Rx(null);
  List<ReportReason> reasons = (SessionManager.shared.getSettings()?.reportReasons ?? []).reversed.toList();
  TextEditingController infoTextController = TextEditingController();
  TextEditingController descriptionTextController = TextEditingController();
  TextEditingController mailTextController = TextEditingController();

  ReportScreenController(this.episode, this.drama);

  @override
  void onReady() {
    infoTextController.text = "${LKeys.ep.tr} : ${episode?.episodeNumber} : ${drama?.title?.tr ?? ''}";
    mailTextController.text = SessionManager.shared.getUser()?.email ?? '';
    super.onReady();
  }

  void selectReason({required ReportReason reason}) {
    selectedReport.value = reason;
  }

  void submitReport() async {
    if (infoTextController.text.isEmpty ||
        descriptionTextController.text.isEmpty ||
        mailTextController.text.isEmpty ||
        selectedReport.value == null) {
      showSnackBar(LKeys.fieldsRequired, type: SnackBarType.error);
      return;
    }

    if (!isMailValid(mailTextController.text)) {
      showSnackBar(LKeys.emailIsNotValid, type: SnackBarType.error);
      return;
    }

    startLoading();
    StatusMessageModel model = await EpisodeService.shared.submitReport(
      episodeId: episode?.id,
      reason: selectedReport.value?.title ?? '',
      description: descriptionTextController.text,
      mail: mailTextController.text,
    );
    stopLoading();
    if (model.status == true) {
      Get.back();

      showSnackBar(LKeys.reportSubmittedSuccessfully, type: SnackBarType.success);
    }
  }
}
