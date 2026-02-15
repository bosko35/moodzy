import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/utilities/const_res.dart';

extension StringExtention on String {
  String addBaseURL() {
    return '${SessionManager.shared.getSettings()?.itemBaseUrl ?? ''}$this';
  }

  String addAssetURL() {
    return '$baseURL$this';
  }
}
