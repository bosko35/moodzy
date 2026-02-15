import 'dart:convert';

import 'package:cine_reel/common/api_services/common_service.dart';
import 'package:cine_reel/common/api_services/user_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/extensions/string_extension.dart';
import 'package:cine_reel/common/managers/ads/interstitial_manager.dart';
import 'package:cine_reel/common/managers/ads/rewarded_ad_manager.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/restart_widget.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/dynamic_translations.dart';
import 'package:cine_reel/models/settings_model.dart';
import 'package:cine_reel/screens/block_by_admin_screen/block_by_admin_screen.dart';
import 'package:cine_reel/screens/dashboard_screen/dashboard_screen.dart';
import 'package:cine_reel/screens/login_screen/login_screen.dart';
import 'package:cine_reel/screens/on_boarding_screen/on_boarding_screen.dart';
import 'package:cine_reel/screens/select_language_screen/select_language_screen.dart';
import 'package:csv/csv.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class SplashScreenController extends BaseController {
  @override
  void onInit() {
    fetchSettings();
    super.onInit();
  }

  void fetchSettings() async {
    // For Web debugging, skip all the complex language/ad logic and just navigate
    // bool showNavigate = await CommonService.shared.fetchGlobalSettings(); 
    
    // Simulate delay then navigate
    Future.delayed(Duration(seconds: 2), () async {
       Get.off(() => LoginScreen());
       
       /*
        if (SessionManager.shared.isLoggedIn()) {
          var model = await UserService.shared.fetchProfileDetail();
          if (model.data?.isBlocked == 0) {
            Get.off(() => DashboardScreen());
          } else {
            Get.off(() => BlockedByAdminScreen());
          }
        } else if (SessionManager.shared.isLanguageSelectionDone() == false) {
          Get.off(() => SelectLanguageScreen(languageNavigationType: LanguageNavigationType.fromStart));
        } else if (SessionManager.shared.isOnBoardingDone() == false) {
          Get.off(() => OnBoardingScreen());
        } else {
          Get.off(() => LoginScreen());
        }
        */
      });
  }

  Future<Map<String, Map<String, String>>> downloadAndParseLanguages(List<Language> languages) async {
    const int maxConcurrentDownloads = 3; // Limit concurrent downloads
    final Set<Future<void>> activeDownloads = {}; // Track active downloads
    final languageData = <String, Map<String, String>>{};

    for (var language in languages) {
      if (language.code != null && language.csvFile != null) {
        // Start the download and add it to the active set
        final downloadTask = downloadAndProcessLanguage(language, languageData);
        activeDownloads.add(downloadTask);

        // Limit concurrency
        if (activeDownloads.length >= maxConcurrentDownloads) {
          // Wait for any download to complete
          await Future.any(activeDownloads);

          // Remove completed tasks from the set
          activeDownloads.removeWhere((task) => task == Future.any(activeDownloads));
        }
      }
    }

    // Wait for all remaining downloads to complete
    await Future.wait(activeDownloads);

    return languageData;
  }

  Future<void> downloadAndProcessLanguage(Language language, Map<String, Map<String, String>> languageData) async {
    try {
      Loggers.info('Downloading: ${language.code}');
      final response = await http.get(Uri.parse(language.csvFile!.addBaseURL()));
      if (response.statusCode == 200) {
        final csvContent = utf8.decode(response.bodyBytes, allowMalformed: true);

        // Parse the CSV into a map
        final parsedMap = _parseCsvToMap(csvContent);
        languageData[language.code!] = parsedMap;

        Loggers.success('Downloaded and parsed: ${language.code}');
      } else {
        Loggers.error('Failed to download ${language.code}: ${response.statusCode}');
      }
    } catch (e) {
      Loggers.error('Error downloading ${language.code}: $e');
    }
  }

  Map<String, String> _parseCsvToMap(String csvContent) {
    final rows = const CsvToListConverter().convert(csvContent);
    final map = <String, String>{};

    for (var row in rows) {
      if (row.length >= 2) {
        map[row[0].toString()] = row[1].toString();
      }
    }

    return map;
  }
}
