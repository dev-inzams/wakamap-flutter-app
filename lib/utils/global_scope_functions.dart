import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:waka/services/notification_service.dart';

@pragma('vm:entry-point')
void onBackgroundNotificationTap(NotificationResponse response) async {
  AppNotificationService.notificationResponse.value = response;
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (message.notification == null) return;
  try {
    await AppNotificationService.showNotification(
      title: message.notification?.title ?? '',
      message: message.notification?.body ?? '',
      payload: jsonEncode(message.data),
    );
  } catch (e) {
    await AppNotificationService.showNotification(
      title: message.notification?.title ?? '',
      message: message.notification?.body ?? '',
      payload: message.data.toString(),
    );
  }
}
