import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/global_scope_functions.dart';

class AppNotificationService {
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static final Rx<NotificationResponse> notificationResponse =
      const NotificationResponse(
    notificationResponseType: NotificationResponseType.selectedNotification,
  ).obs;
  static const AndroidNotificationDetails androidNotificationDetails =
      AndroidNotificationDetails(
    AppConstants.notificationChannelID,
    AppConstants.notificationChannelName,
    channelDescription: AppConstants.notificationChannelDescription,
    importance: Importance.max,
    priority: Priority.max,
    ticker: AppConstants.notificationChannelTicker,
  );

  static const DarwinNotificationDetails darwinNotificationDetails =
      DarwinNotificationDetails(
    presentAlert: true,
    presentBadge: true,
    presentBanner: true,
    presentSound: true,
  );

  static int get generateNotificationID =>
      DateTime.now().millisecondsSinceEpoch ~/ 1000;

  static void _onNotificationTap(NotificationResponse response) async {
    notificationResponse.value = response;
  }

  static Future<void> showNotification({
    required String title,
    required String message,
    String? payload,
  }) async {
    try {
      const NotificationDetails notificationDetails = NotificationDetails(
        android: androidNotificationDetails,
        iOS: darwinNotificationDetails,
      );
      await flutterLocalNotificationsPlugin.show(
        generateNotificationID,
        title,
        message,
        notificationDetails,
        payload: payload,
      );
    } catch (e) {
      log('Error: ${e.toString()}');
    }
  }

  static Future<void> init() async {
    if (kIsWeb) {
      return;
    }
    try {
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const DarwinInitializationSettings initializationSettingsIOS =
          DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      const InitializationSettings initializationSettings =
          InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsIOS,
      );
      await flutterLocalNotificationsPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: _onNotificationTap,
        onDidReceiveBackgroundNotificationResponse: onBackgroundNotificationTap,
      );
    } catch (e, stackTrace) {
      log(
        'Notification service init failed: $e',
        name: 'AppNotificationService',
        stackTrace: stackTrace,
      );
    }
  }
}
