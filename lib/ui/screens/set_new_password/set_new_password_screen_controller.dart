import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/extensions/form_state.dart';
import 'package:waka/utils/extensions/text_editing_controller.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/validator_helper.dart';

class SetNewPasswordScreenController extends GetxController {
  final localStorageService = Get.find<AppLocalStorageService>();
  String token = '';
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  CountryCode selectedCountryCode = AppSingleton.instance.currentCountryCode;
  bool hidePassword = true;
  bool hideConfirmPassword = true;
  final setNewPasswordFormKey = GlobalKey<FormState>();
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

  void onToggleConfirmPasswordButtonTap() {
    hideConfirmPassword = !hideConfirmPassword;
    update();
  }

  bool _validateSetNewPassword() {
    if (setNewPasswordFormKey.currentState?.isInvalid ?? true) {
      return false;
    }
    return true;
  }

  void onSetNewPasswordButtonTap() async {
    if (_validateSetNewPassword() == false) {
      return;
    }
    isLoading = true;
    final response = await APIRepo.setNewPassword(
      requestBody: {
        'password': passwordController.trimmedText,
      },
      token: token,
    );
    isLoading = false;
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        onSetNewPasswordButtonTap();
        return;
      }
      return;
    }

    // On sucesss
    AppHelper.showSnackBar('Please login again to continue');
    localStorageService.saveUserToken(token);
    Get.offAndToNamed(AppRoutes.login);
  }

  void onLoginButtonTap() {
    Get.back();
  }

  String? passwordValidator(String? text) {
    final passwordValidationMessage =
        ValidatorHelper.createPasswordValidator(text);
    if (passwordValidationMessage != null) {
      return passwordValidationMessage;
    }
    if (confirmPasswordController.text != text) {
      return 'Must match with confirm password';
    }
    return null;
  }

  String? confirmPasswordValidator(String? text) {
    final passwordValidationMessage =
        ValidatorHelper.createPasswordValidator(text);
    if (passwordValidationMessage != null) {
      return passwordValidationMessage;
    }
    if (passwordController.text != text) {
      return 'Must match with password';
    }
    return null;
  }

  void _getScreenParameter() {
    final argument = Get.arguments;
    if (argument is String) {
      token = argument;
    }
  }

  @override
  void onInit() {
    _getScreenParameter();
    passwordController.addListener(update);
    confirmPasswordController.addListener(update);
    super.onInit();
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
