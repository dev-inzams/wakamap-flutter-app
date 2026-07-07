import 'dart:async';

import 'package:get/get.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/routes.dart';

class SplashScreenController extends GetxController {
  Completer<bool> splashCompleter = Completer<bool>();

  Future<void> _initialize() async {
    await AppSingleton.instance.initializationsFromSplash();
    splashCompleter.complete(true);
  }

  Future<void> _delayThenGoNextScreen() async {
    await Future.delayed(const Duration(milliseconds: 800));
    await splashCompleter.future;
    _goNextScreen();
  }

  void _goNextScreen() {
    final localStorageService = Get.find<AppLocalStorageService>();
    if (localStorageService.isLoggedIn()) {
      Get.offAllNamed(AppRoutes.homeNavigator);
      return;
    }
    if (localStorageService.getIsIntroVisited()) {
      Get.offAllNamed(AppRoutes.homeNavigator);
      return;
    }
    Get.offAllNamed(AppRoutes.intro);
  }

  @override
  void onInit() async {
    splashCompleter = Completer();
    _initialize();
    _delayThenGoNextScreen();
    super.onInit();
  }
}
