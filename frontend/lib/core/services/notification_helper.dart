import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:jv_scan_new/core/services/local_notification.dart';
import 'package:jv_scan_new/core/utils/custom_print.dart';

class NotificationHelper {
  /// initNotification Call This Function in MyApp init

  static initNotification() async {
    await NotificationHelper().initFCM();
    await LocalNotificationHelper.initLocalNotification();
    customPrint("Notification Initialize");
  }

  Future<void> initFCM() async {
    final messaging = FirebaseMessaging.instance;
    await messaging.requestPermission();
    await Future.delayed(const Duration(seconds: 1), () async {
      final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
      if (initialMessage != null) {
        handleDataAndRoute(initialMessage.data);
      }
    });
    FirebaseMessaging.onMessageOpenedApp.listen((event) => handleDataAndRoute(event.data));
    FirebaseMessaging.onMessage.listen(showNotification);
  }

  Future<void> showNotification(RemoteMessage message) async {
    customPrint("===>>> Notification Data = ${message.data}");
    try {
      await LocalNotificationHelper.simpleNotification(
        id: message.notification.hashCode,
        title: message.notification?.title ?? '',
        body: message.notification?.body ?? '',
        payload: jsonEncode(message.data),
      );
    } catch (e) {
      customPrint("===>>> Notification Error = ${e.toString()}");
    }
  }

  /// getFirebaseToken

  static Future<String> getFcmToken() async {
    final fcmToken = await FirebaseMessaging.instance.getToken() ?? "";
    customPrint("===>>> FCM Token :: $fcmToken");
    return fcmToken;
  }

  /// handleDataAndRoute Get Data After Press User on Notification (Add Route Hear Or Use Data For Specific Task)

  static handleDataAndRoute(Map data) {
    customPrint("===>>> Notification handleDataAndRoute ===>> $data");
    // if (data["type"] == eventReminderType) {
    //   if (data["id"] != null) {
    //     navigatorKey.currentState?.pushNamed(
    //       EventDetailsPage.name,
    //       arguments: EventDetailsPageModel(id: data["id"] ?? ""),
    //     );
    //   }
    //   return;
    // }
    // if (data["type"] == chatMessageType || data["type"] == matchType) {
    //   if (data["id"] != null) {
    //     navigatorKey.currentState?.pushNamed(
    //       ChatDetailsPage.name,
    //       arguments: ChatDetailsPageModel(mid: data["id"] ?? ""),
    //     );
    //   }
    //   return;
    // }
  }
}
