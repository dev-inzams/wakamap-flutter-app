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
import 'package:waka/utils/extensions/text_editing_controller.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/validator_helper.dart';

class SignupScreenController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  CountryCode selectedCountryCode = AppSingleton.instance.currentCountryCode;
  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool isCheckboxSelected = false;
  final signupFormKey = GlobalKey<FormState>();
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

  void onCheckBoxChanged(bool? value) {
    isCheckboxSelected = value ?? false;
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

  void onSignupButtonTap() async {
    if ((signupFormKey.currentState?.validate() ?? false) == false) {
      return;
    }
    isLoading = true;
    final response = await APIRepo.otpRequest(
      requestBody: {
        'identifier': identifier,
        'action': 'signup',
      },
    );
    isLoading = false;
    if (response?.error ?? true) {
      await APIHelper.onError(
        apiResponse: response,
      );
      return;
    }

    // On sucesss
    AppHelper.showSnackBar('Please verify your phone number first');
    Get.offAndToNamed(
      AppRoutes.otp,
      arguments: OtpScreenParameter(
        intent: OtpIntent.signup,
        signUpDetails: SignupDetails(
          name: nameController.text,
          email: emailController.text,
          phone: completePhoneNumber,
          password: passwordController.text,
          confirmPassword: confirmPasswordController.text,
          role: 'user',
          otpIdentifier: identifier,
          isIdentifierPhone:
              AppSingleton.instance.settingsDetails.otpVerificationTypeAsEnum ==
                  OtpVerificationType.phone,
        ),
        forgetPasswordDetails: ForgetPasswordDetails(),
      ),
    );
  }

/*   Future<void> signup() async {
    if (_validateSignup() == false) {
      return;
    }
    isLoading = true;
    final response = await APIRepo.signup(
      requestBody: {
        'phone': phoneController.text,
        'action': 'signup',
      },
    );
    isLoading = false;
    if (response?.error??true) {
      APIHelper.onError(response?.errorMessage);
      return;
    }  
    // On sucesss
    AppHelper.showSnackBar(response!.message);
    Get.toNamed(
      AppRoutes.otp,
      arguments: SignupDetails(
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
      ),
    );
  } */

  void onLoginButtonTap() {
    Get.back();
  }

  String? nameValidator(String? text) {
    return ValidatorHelper.nameValidator(text);
  }

  String? emailValidator(String? text) {
    return ValidatorHelper.emailValidator(text);
  }

  String? phoneValidator(String? text) =>
      ValidatorHelper.phoneValidator(completePhoneNumber);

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

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
