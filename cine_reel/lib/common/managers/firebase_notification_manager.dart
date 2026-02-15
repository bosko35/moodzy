import 'dart:io';

import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'loggers.dart';

class FirebaseNotificationManager {
  static var shared = FirebaseNotificationManager();
  FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  AndroidNotificationChannel channel = AndroidNotificationChannel(
    'cine_reel', // id
    'CineReel Notification', // title
    playSound: true,
    enableLights: true,
    enableVibration: true,
    importance: Importance.max,
  );

  String newMessageId = '';

  void init() async {
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, sound: true);

    await firebaseMessaging.requestPermission(alert: true, badge: false, sound: true);

    var initializationSettingsAndroid = const AndroidInitializationSettings('@mipmap/ic_launcher');

    var initializationSettingsIOS = const DarwinInitializationSettings(
      defaultPresentAlert: true,
      defaultPresentSound: true,
      defaultPresentBadge: false,
    );

    var initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      if (message.messageId != newMessageId || Platform.isAndroid) {
        newMessageId = message.messageId!;
        Loggers.info('Notification: ${message.messageId}');
        showNotification(message);
      }
    });

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
    getNotificationToken((token) {});
    subscribeToTopic(notificationTopic);
  }

  void showNotification(RemoteMessage message) {
    flutterLocalNotificationsPlugin.show(
      1,
      message.data['title'],
      message.data['body'],
      NotificationDetails(
        iOS: const DarwinNotificationDetails(presentSound: true, presentAlert: true, presentBadge: false),
        android: AndroidNotificationDetails(channel.id, channel.name),
      ),
    );
  }

  void getNotificationToken(Function(String token) completion) async {
    try {
      await FirebaseMessaging.instance.getToken().then(
        (value) {
          if (value?.isEmpty == true || value == null) {
            Loggers.error('Token: $value');
            completion('No Token');
          } else {
            Loggers.success('Token: $value');
            completion(value);
          }
        },
        onError: (error) {
          completion('No Token');
        },
      );
    } catch (e) {
      completion('No Token');
    }
  }

  void subscribeToTopic(String topic) async {
    var user = SessionManager.shared.getUser();
    if (user == null || user.shouldNotify == 1) {
      await firebaseMessaging.subscribeToTopic('${topic}_${Platform.isIOS ? 'ios' : 'android'}').onError((
        error,
        stackTrace,
      ) {
        Loggers.error(error);
      });
      try {
        if (kDebugMode) await firebaseMessaging.subscribeToTopic('test_${topic}_${Platform.isIOS ? 'ios' : 'android'}');
      } catch (e) {
        Loggers.error('No Token, So not subscribe');
      }
    }
  }

  void unsubscribeToTopic(String topic) async {
    await firebaseMessaging.unsubscribeFromTopic('${topic}_${Platform.isIOS ? 'ios' : 'android'}');

    if (kDebugMode) await firebaseMessaging.unsubscribeFromTopic('test_${topic}_${Platform.isIOS ? 'ios' : 'android'}');
  }

  void setupListener() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      Loggers.success("Notification Receive Success :: ${message.notification?.body}");

      showNotification(message);
    });
  }
}
