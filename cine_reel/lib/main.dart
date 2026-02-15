import 'package:cine_reel/common/managers/ads/interstitial_manager.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/restart_widget.dart';
import 'package:cine_reel/common/managers/subscription_manager.dart';
import 'package:cine_reel/utilities/color_res.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'common/managers/ads/ad_manager.dart';
import 'common/managers/ads/rewarded_ad_manager.dart';
import 'common/managers/session_manager.dart';
import 'localization/dynamic_translations.dart';
import 'screens/splash_screen/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await GetStorage.init();

  // Try to initialize core managers needed for UI
  try {
    SessionManager.shared;
    SubscriptionManager.shared;
    Get.put(DynamicTranslations());
  } catch (e) {
    print('Core manager initialization failed: $e');
  }

  // DISABLING ADS AND FIREBASE TEMPORARILY TO FIX WHITE SCREEN
  try {
    await Firebase.initializeApp();
  } catch (e) {
    print('Firebase initialization failed: $e');
  }

  /*
  try {
    await MobileAds.instance.initialize();
  } catch (e) {
    print('MobileAds initialization failed: $e');
  }

  AdsManager.shared.requestConsentInfoUpdate();
  InterstitialManager.shared;
  RewardedAdManager.shared;
  */

  FlutterError.onError = (FlutterErrorDetails details) {
    Loggers.error(details.exception.toString());
    if (details.library == 'image resource service' &&
        (details.exception.toString().contains('404') || details.exception.toString().contains('403'))) {
      return;
    }
    FlutterError.presentError(details);
  };

  // Web doesn't support forcing orientation easily, wrap in try-catch or skip
  try {
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  } catch (e) {
    print('Orientation mismatch: $e');
  }

  runApp(RestartWidget(child: const MyApp()));
}

/*
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  print('DEBUG: App Started');
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: Text('DEBUG MODE: If you see this, Flutter Web is working!', textDirection: TextDirection.ltr),
        ),
      ),
    ),
  );
}
*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      onInit: () {},
      builder: (context, child) {
        return ScrollConfiguration(behavior: MyScrollBehavior(), child: child!);
      },
      translations: Get.find<DynamicTranslations>(),
      locale: Locale(SessionManager.shared.getLang()),
      fallbackLocale: Locale(SessionManager.shared.getFallbackLang()),
      debugShowCheckedModeBanner: false,
      title: appName,
      themeMode: ThemeMode.dark,

      darkTheme: darkTheme,
      home: SplashScreen(),
    );
  }
}

class MyScrollBehavior extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}
