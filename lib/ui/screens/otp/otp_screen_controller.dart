import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/models/enums/otp_intent.dart';
import 'package:waka/models/local/forget_password_details.dart';
import 'package:waka/models/local/signup_details.dart';
import 'package:waka/models/screen_parameters/otp_screen_parameter.dart';
import 'package:waka/services/firebase.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/ui/screens/home_navigator/home_navigator_screen_controller.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/validator_helper.dart';

class OTPScreenController extends GetxController {
  final localStorageService = Get.find<AppLocalStorageService>();
  TextEditingController otpController = TextEditingController();
  OtpIntent intent = OtpIntent.unknown;
  SignupDetails signupDetails = SignupDetails();
  ForgetPasswordDetails forgetPasswordDetails = ForgetPasswordDetails();
  bool isIdentifierPhone = false;
  String identifier = '';
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  Timer countdownTimer = Timer(
    Duration.zero,
    () {},
  );
  final totalDuration = const Duration(minutes: 3);
  Duration remainingDuration = Duration.zero;
  bool get isWaitingDone => remainingDuration.inSeconds <= 0;

/*   void onResendOTPButtonTap() {
    switch (intent) {
      case OtpIntent.signup:
        break;
      case OtpIntent.forgetPassword:
        break;
      case OtpIntent.profileUpdate:
        break;
      default:
    }
  } */

  void onSubmitButtonTap() {
    switch (intent) {
      case OtpIntent.signup:
        signupOtp();
        break;
      case OtpIntent.forgetPassword:
        verifyForgetPasswordOtp();
        break;
      case OtpIntent.profileUpdate:
        break;
      default:
    }
  }

  void onResentOTPButtonTap() {
    switch (intent) {
      case OtpIntent.signup:
        resendSignupOtp();
        break;
      case OtpIntent.forgetPassword:
        resendForgetPasswordOtp();
        break;
      case OtpIntent.profileUpdate:
        break;
      default:
    }
  }

  Future<void> resendSignupOtp() async {
    isLoading = true;
    final response = await APIRepo.otpRequest(
      requestBody: {
        'identifier': signupDetails.otpIdentifier,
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
    AppHelper.showSnackBar('Successfully resend OTP. Please check again');
    restartCountdown();
  }

  Future<void> resendForgetPasswordOtp() async {
    isLoading = true;
    final response = await APIRepo.otpRequest(
      requestBody: {
        'identifier': forgetPasswordDetails.otpIdentifier,
        'action': 'forgot_password',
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
    AppHelper.showSnackBar('Successfully resend OTP. Please check again');
    restartCountdown();
  }

  Future<void> signupOtp() async {
    final request = signupDetails.toJson();
    request['otp'] = otpController.text;
    final fcmToken = await AppFirebaseService.getFCMToken;
    request['fcm_token'] = fcmToken;
    isLoading = true;
    final response = await APIRepo.signup(
      requestBody: request,
    );
    isLoading = false;
    if (response?.error ?? true) {
      await APIHelper.onError(
        apiResponse: response,
      );
      return;
    }

    // On sucesss
    AppHelper.showSnackBar('Thank you for registering our app');
    await localStorageService.saveUserToken(response!.data.accessToken);
    await AppFirebaseService.syncFcmTokenWithBackend();
    // Get.offAllNamed(AppRoutes.homeNavigator);

    final homeNavigatorScreenController =
        Get.find<HomeNavigatorScreenController>();
    homeNavigatorScreenController.getProfileDetails();
    AppHelper.getBackToHomePage();
    HomeNavigatorScreenController.instance?.onInit();
  }

  Future<void> verifyForgetPasswordOtp() async {
    isLoading = true;
    final response = await APIRepo.forgetPasswordOtpVerify(
      requestBody: {
        'identifier': forgetPasswordDetails.otpIdentifier,
        'action': 'forgot_password',
        'otp_code': otpController.text,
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
    AppHelper.showSnackBar(response!.message);
    Get.offAndToNamed(
      AppRoutes.setNewPassword,
      arguments: response.data.accessToken,
    );
  }

  String? emailValidator(String? text) {
    return ValidatorHelper.emailOrPhoneValidator(text);
  }

  String? passwordValidator(String? text) {
    return ValidatorHelper.loginPasswordValidator(text);
  }

  void restartCountdown() {
    remainingDuration = totalDuration;
    update();
    countdownTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        remainingDuration = totalDuration - Duration(seconds: timer.tick);
        update();
        if (isWaitingDone) {
          timer.cancel();
        }
      },
    );
  }

  void _getScreenParameter() {
    final argument = Get.arguments;
    if (argument is OtpScreenParameter) {
      intent = argument.intent;
      signupDetails = argument.signUpDetails;
      forgetPasswordDetails = argument.forgetPasswordDetails;
      switch (intent) {
        case OtpIntent.signup:
          identifier = signupDetails.otpIdentifier;
          isIdentifierPhone = signupDetails.isIdentifierPhone;
          break;
        case OtpIntent.forgetPassword:
          identifier = forgetPasswordDetails.otpIdentifier;
          isIdentifierPhone = forgetPasswordDetails.isIdentifierPhone;
        default:
      }
    }
  }

  @override
  void onInit() {
    _getScreenParameter();
    restartCountdown();
    otpController.addListener(update);
    super.onInit();
  }

  @override
  void onClose() {
    if (countdownTimer.isActive) {
      countdownTimer.cancel();
    }
    otpController.dispose();
    super.onClose();
  }
}
