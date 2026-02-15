import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/restart_widget.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:get/get.dart';

class SelectLanguageScreenController extends BaseController {
  Rx<Language?> selectedLanguage = Rx(null);
  RxList<Language> languages = <Language>[].obs;

  @override
  void onInit() {
    initLanguage();
    super.onInit();
  }

  void initLanguage() {
    List<Language> items = SessionManager.shared.getSettings()?.languages ?? [];
    items.sort((a, b) => (a.title ?? '').compareTo(b.title ?? ''));
    for (Language element in items) {
      if (element.status == 1) {
        languages.add(element);
      }
    }
    selectedLanguage.value =
        languages.firstWhere((element) {
              return element.code == SessionManager.shared.getLang();
            })
            as Language?;
  }

  void onLanguageChange(Language? value) {
    selectedLanguage.value = value;
    SessionManager.shared.setLang(value?.code ?? 'en');
    RestartWidget.restartApp(Get.context!);
  }
}
