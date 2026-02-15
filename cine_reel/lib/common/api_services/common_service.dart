import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/utilities/web_service.dart';

import 'api_service.dart';

class CommonService {
  static var shared = CommonService();

  Future<bool> fetchGlobalSettings() async {
    SettingModel settingsModel = await ApiService.shared.call(
      url: WebService.fetchSettings,
      fromJson: SettingModel.fromJson,
    );

    var setting = settingsModel.data;
    if (setting != null) {
      SessionManager.shared.setSettings(setting);
      return true;
    }
    return false;
  }
}
