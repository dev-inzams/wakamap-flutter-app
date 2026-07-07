import 'package:get/get.dart';
import 'package:waka/services/firebase.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/utils/constants/routes.dart';

class IntroScreenController extends GetxController {
  void onLetsGetGoingButtonTap() {
    final localStorageService = Get.find<AppLocalStorageService>();
    localStorageService.saveIsIntroVisited(true);
    Get.offAndToNamed(AppRoutes.homeNavigator);
  }

  @override
  void onInit() {
    AppFirebaseService.requestNotificationPermission();
    super.onInit();
  }
}
