import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/models/enums/otp_intent.dart';
import 'package:waka/models/enums/otp_verification_type.dart';
import 'package:waka/models/local/forget_password_details.dart';
import 'package:waka/models/local/signup_details.dart';
import 'package:waka/models/screen_parameters/otp_screen_parameter.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/extensions/form_state.dart';
import 'package:waka/utils/extensions/text_editing_controller.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/validator_helper.dart';

class ForgetPasswordScreenController extends GetxController {
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  CountryCode selectedCountryCode = AppSingleton.instance.currentCountryCode;
  final forgetPasswordFormKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  String get identifier =>
      switch (AppSingleton.instance.settingsDetails.otpVerificationTypeAsEnum) {
        OtpVerificationType.email => emailController.trimmedText,
        OtpVerificationType.phone => completePhoneNumber,
        _ => emailController.trimmedText,
      };

  String get completePhoneNumber =>
      (selectedCountryCode.dialCode ?? '') + phoneController.trimmedText;

  void onCountryCodeChange(CountryCode countryCode) {
    selectedCountryCode = countryCode;
    AppSingleton.instance.currentCountryCode = countryCode;
    update();
  }

  void onRequestOtpButtonTap() async {
    if (_validateForgetPassword() == false) {
      return;
    }
    isLoading = true;
    final response = await APIRepo.forgetPasswordOtpRequest(
      requestBody: {
        'identifier': identifier,
        'action': 'forgot_password',
      },
    );
    isLoading = false;
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        onRequestOtpButtonTap();
        return;
      }
      return;
    }

    // On sucesss
    AppHelper.showSnackBar(
      'Please verify your ${AppSingleton.instance.settingsDetails.otpVerificationTypeAsEnum.viewableText} first',
    );
    Get.offAndToNamed(
      AppRoutes.otp,
      arguments: OtpScreenParameter(
        intent: OtpIntent.forgetPassword,
        forgetPasswordDetails: ForgetPasswordDetails(
          email: emailController.trimmedText,
          phone: completePhoneNumber,
          isIdentifierPhone:
              AppSingleton.instance.settingsDetails.otpVerificationTypeAsEnum ==
                  OtpVerificationType.phone,
          otpIdentifier: identifier,
        ),
        signUpDetails: SignupDetails(),
      ),
    );
  }

  bool _validateForgetPassword() {
    // if ((forgetPasswordFormKey.currentState?.validate() ?? false) == false) {
    if (forgetPasswordFormKey.currentState?.isInvalid ?? true) {
      return false;
    }
    return true;
  }

  String? emailValidator(String? text) {
    return ValidatorHelper.emailValidator(text);
  }

  String? phoneValidator(String? text) =>
      ValidatorHelper.phoneValidator(completePhoneNumber);

  @override
  void onClose() {
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
