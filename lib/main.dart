import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/services/app_link_service.dart';
import 'package:waka/services/firebase.dart';
import 'package:waka/services/mobile_performance_service.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MobilePerformanceService.configure();
  await AppLinkService.instance.initialize();

  if (kIsWeb) {
    await _initializeDeferredServices();
  }

  runApp(const WakaApp());

  if (!kIsWeb) {
    MobilePerformanceService.runAfterFirstFrame(_initializeDeferredServices);
  }
}

Future<void> _initializeDeferredServices() async {
  await Future.wait([
    AppSingleton.instance.initializationsFromMain(),
    AppFirebaseService.appFirebaseInitializations(),
  ]);
}

class WakaApp extends StatelessWidget {
  const WakaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Waka',
      theme: AppTheme.appThemeData,
      getPages: AppRoutes.pages,
      unknownRoute: AppRoutes.unknownScreenRoute,
      initialRoute: AppRoutes.splash,
    );
  }
}
