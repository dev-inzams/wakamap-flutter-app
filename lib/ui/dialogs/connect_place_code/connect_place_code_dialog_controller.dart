import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/extensions/text_editing_controller.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

class ConnectPlaceCodeDialogController extends GetxController {
  TextEditingController codeController = TextEditingController();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  void onConnectButtonTap() {
    if (isLoading) {
      return;
    }
    if (codeController.trimmedText.isEmpty) {
      APIHelper.onFailure('Please enter a place code');
      return;
    }
    decodePlaceCode();
  }

  void onCloseButtonTap() {
    Get.back();
  }

  Future<void> decodePlaceCode() async {
    isLoading = true;
    final response = await APIRepo.decodePlaceCode(
      requestBody: {
        'placeCode': codeController.trimmedText,
      },
    );
    isLoading = false;
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        decodePlaceCode();
        return;
      }
      return;
    }
    if (response!.data.isEmpty) {
      APIHelper.onFailure('Place code not found');
      return;
    }

    // On sucesss
    AppHelper.showSnackBar(response.message);
    Get.back();
    Get.toNamed(AppRoutes.connectMap, arguments: response.data);
  }

  @override
  void onInit() {
    final argument = Get.arguments;
    if (argument is String) {
      codeController.text = argument.trim();
    }
    super.onInit();
  }

  @override
  void onClose() {
    codeController.dispose();
    super.onClose();
  }
}
