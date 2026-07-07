import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/services/firebase.dart';
import 'package:waka/services/app_link_service.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/services/polling_result_upload_queue_service.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/ui/screens/home_navigator/home_navigator_screen_controller.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/validator_helper.dart';

class LoginScreenController extends GetxController {
  final localStorageService = Get.find<AppLocalStorageService>();
  final profileService = Get.find<ProfileService>();
  TextEditingController emailPhoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool hidePassword = true;
  final loginFormKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  void onTogglePasswordButtonTap() {
    hidePassword = !hidePassword;
    update();
  }

  void onForgetPasswordTap() {
    Get.toNamed(AppRoutes.forgetPassword);
  }

  void onFacebookButtonTap() {}
  void onGoogleButtonTap() {}
  void onLoginButtonTap() {
    if ((loginFormKey.currentState?.validate() ?? false) == false) {
      return;
    }
    login();
  }

  Future<void> login() async {
    final String identifier = emailPhoneController.text;
    final fcmToken = await AppFirebaseService.getFCMToken;
    final requestBody = <String, dynamic>{
      'identifier': identifier,
      'password': passwordController.text,
    };
    if (fcmToken.isNotEmpty) {
      requestBody['fcm_token'] = fcmToken;
    }
    isLoading = true;
    final response = await APIRepo.login(requestBody: requestBody);
    isLoading = false;
    if (response == null) {
      await APIHelper.onError(
        apiResponse: response,
      );
      return;
    } else if (response.error) {
      APIHelper.onFailure(response.errorMessage);
      return;
    }
    // On sucesss
    final token = response.data.accessToken;
    await localStorageService.saveUserToken(token);
    await AppFirebaseService.syncFcmTokenWithBackend();
    await profileService.persistProfile(response.data.user);
    AppHelper.showSnackBar(response.message);
    // Get.offAllNamed(AppRoutes.homeNavigator);
    AppHelper.getBackToHomePage();
    HomeNavigatorScreenController.instance?.onInit();
    if (Get.isRegistered<PollingResultUploadQueueService>()) {
      Future<void>.delayed(
        const Duration(milliseconds: 350),
        () => Get.find<PollingResultUploadQueueService>().processQueue(
          showNotifications: true,
        ),
      );
    }
    Future<void>.delayed(
      const Duration(milliseconds: 250),
      AppLinkService.instance.processPendingLink,
    );
  }

  void onRegisterNowButtonTap() {
    Get.toNamed(AppRoutes.signup);
  }

  String? emailValidator(String? text) {
    return ValidatorHelper.emailOrPhoneValidator(text);
  }

  String? passwordValidator(String? text) {
    return ValidatorHelper.loginPasswordValidator(text);
  }

  @override
  void onClose() {
    emailPhoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
