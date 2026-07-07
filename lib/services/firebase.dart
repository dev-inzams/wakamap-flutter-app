import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/services/notification_service.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/global_scope_functions.dart';

class AppFirebaseService {
  static bool _isFirebaseInitialized = false;
  static bool _handlersAttached = false;
  static Future<void>? _initializationFuture;
  static StreamSubscription<String>? _tokenRefreshSubscription;

  static FirebaseMessaging get firebaseMessageInstance =>
      FirebaseMessaging.instance;

  static Future<String> get getFCMToken async {
    if (!_isFirebaseInitialized) {
      await appFirebaseInitializations();
      if (!_isFirebaseInitialized) {
        return '';
      }
    }
    try {
      return await firebaseMessageInstance.getToken() ?? '';
    } catch (e, stackTrace) {
      log(
        'Failed to get FCM token: $e',
        name: 'AppFirebaseService',
        stackTrace: stackTrace,
      );
      return '';
    }
  }

  static Future<void> appFirebaseInitializations() =>
      _initializationFuture ??= _runFirebaseInitializations();

  static Future<void> _runFirebaseInitializations() async {
    await _initializeFirebase();
    if (!_isFirebaseInitialized) {
      _initializationFuture = null;
      return;
    }
    if (_handlersAttached) {
      return;
    }
    try {
      FirebaseMessaging.onMessage.listen(onForegroundHandler);
      if (!kIsWeb) {
        FirebaseMessaging.onBackgroundMessage(
          firebaseMessagingBackgroundHandler,
        );
      }
      _attachTokenRefreshListener();
      _handlersAttached = true;
    } catch (e, stackTrace) {
      log(
        'Failed to attach Firebase messaging handlers: $e',
        name: 'AppFirebaseService',
        stackTrace: stackTrace,
      );
    }
  }

  static void _attachTokenRefreshListener() {
    _tokenRefreshSubscription ??=
        firebaseMessageInstance.onTokenRefresh.listen((token) async {
      await _syncProvidedTokenWithBackend(token);
    });
  }

  static Future<void> onForegroundHandler(RemoteMessage remoteMessage) async {
    try {
      await AppNotificationService.showNotification(
        title: remoteMessage.notification?.title ?? '',
        message: remoteMessage.notification?.body ?? '',
        payload: jsonEncode(remoteMessage.data),
      );
    } catch (e) {
      await AppNotificationService.showNotification(
        title: remoteMessage.notification?.title ?? '',
        message: remoteMessage.notification?.body ?? '',
        payload: remoteMessage.data.toString(),
      );
    }
  }

  static Future<void> _initializeFirebase() async {
    if (_isFirebaseInitialized || Firebase.apps.isNotEmpty) {
      _isFirebaseInitialized = true;
      return;
    }
    try {
      if (kIsWeb) {
        final webOptions = _webFirebaseOptions;
        if (webOptions == null) {
          log(
            'Skipping Firebase init on web: missing FIREBASE_WEB_APP_ID or FIREBASE_WEB_API_KEY.',
            name: 'AppFirebaseService',
          );
          return;
        }
        await Firebase.initializeApp(options: webOptions);
      } else {
        await Firebase.initializeApp();
      }
      _isFirebaseInitialized = true;
    } catch (e, stackTrace) {
      _isFirebaseInitialized = false;
      log(
        'Firebase initialization failed: $e',
        name: 'AppFirebaseService',
        stackTrace: stackTrace,
      );
    }
  }

  static FirebaseOptions? get _webFirebaseOptions {
    const apiKey = String.fromEnvironment(
      'FIREBASE_WEB_API_KEY',
      defaultValue: '',
    );
    const appId = String.fromEnvironment(
      'FIREBASE_WEB_APP_ID',
      defaultValue: '',
    );
    const messagingSenderId = String.fromEnvironment(
      'FIREBASE_MESSAGING_SENDER_ID',
      defaultValue: '626802069508',
    );
    const projectId = String.fromEnvironment(
      'FIREBASE_PROJECT_ID',
      defaultValue: 'waka-map-15f53',
    );
    const authDomain = String.fromEnvironment(
      'FIREBASE_AUTH_DOMAIN',
      defaultValue: 'waka-map-15f53.firebaseapp.com',
    );
    const storageBucket = String.fromEnvironment(
      'FIREBASE_STORAGE_BUCKET',
      defaultValue: 'waka-map-15f53.firebasestorage.app',
    );
    const measurementId = String.fromEnvironment(
      'FIREBASE_WEB_MEASUREMENT_ID',
      defaultValue: '',
    );

    if (apiKey.isEmpty || appId.isEmpty) {
      return null;
    }
    return FirebaseOptions(
      apiKey: apiKey,
      appId: appId,
      messagingSenderId: messagingSenderId,
      projectId: projectId,
      authDomain: authDomain,
      storageBucket: storageBucket,
      measurementId: measurementId.isEmpty ? null : measurementId,
    );
  }

  static Future<NotificationSettings?> requestNotificationPermission() async {
    if (!_isFirebaseInitialized) {
      await appFirebaseInitializations();
      if (!_isFirebaseInitialized) {
        return null;
      }
    }
    try {
      final settings = await firebaseMessageInstance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      if (settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional) {
        await syncFcmTokenWithBackend();
      }
      return settings;
    } catch (e, stackTrace) {
      log(
        'Failed to request notification permission: $e',
        name: 'AppFirebaseService',
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  static Future<void> syncFcmTokenWithBackend() async {
    final token = await getFCMToken;
    if (token.isEmpty) {
      return;
    }
    await _syncProvidedTokenWithBackend(token);
  }

  static Future<void> removeCurrentFcmTokenFromBackend() async {
    final token = await getFCMToken;
    if (token.isEmpty || !Get.isRegistered<AppLocalStorageService>()) {
      return;
    }

    final localStorageService = Get.find<AppLocalStorageService>();
    if (localStorageService.isNotLoggedIn()) {
      return;
    }

    await APIRepo.removeFcmToken(fcmToken: token);
  }

  static Future<void> _syncProvidedTokenWithBackend(String token) async {
    if (token.isEmpty || !Get.isRegistered<AppLocalStorageService>()) {
      return;
    }

    final localStorageService = Get.find<AppLocalStorageService>();
    if (localStorageService.isNotLoggedIn()) {
      return;
    }

    await APIRepo.syncFcmToken(fcmToken: token);
  }
}
