import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:waka/models/enums/ui/profile_attribute.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/extensions/text_editing_controller.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

class ProfileUpdateTextFieldBottomSheetController extends GetxController {
  final profileService = Get.find<ProfileService>();
  ProfileDetails get profile => profileService.profile;
  ProfileAttribute profileAttribute = ProfileAttribute.unknown;
  TextEditingController textController = TextEditingController();
  String textFieldLabel = '';
  String textFieldHint = '';
  String _initialValue = '';
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  bool _validateProfileUpdate() {
    if (textController.trimmedText.isEmpty) {
      AppHelper.showSnackBar('This field can not be empty');
      return false;
    }
    return true;
  }

  void onUpdateButtonTap() {
    if (isLoading) {
      return;
    }
    if (_validateProfileUpdate() == false) {
      return;
    }
    _updateProfile();
  }

  Future<void> _updateProfile() async {
    final value = textController.trimmedText;
    if (value == _initialValue) {
      Get.back(result: false);
      return;
    }
    if (profileAttribute != ProfileAttribute.name) {
      AppHelper.showSnackBar('Unsupported profile field');
      return;
    }
    isLoading = true;
    final response = await APIRepo.updateProfile(
      requestBody: {
        'name': value,
      },
    );
    isLoading = false;
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        await _updateProfile();
        return;
      }
      return;
    }

    // On sucesss
    AppHelper.showSnackBar(response!.message);
    if (response.data.isNotEmpty) {
      await profileService.persistProfile(response.data);
    } else {
      await profileService.refreshProfileDetails();
    }
    Get.back(result: true);
  }

  void _initializationBottomSheet() {
    switch (profileAttribute) {
      case ProfileAttribute.name:
        textFieldLabel = 'Name';
        textFieldHint = 'Your name';
        textController.text = profile.name;
        _initialValue = profile.name;
        break;
      default:
    }
  }

  void _getBottomsheetParameter() {
    final argument = Get.arguments;
    if (argument is ProfileAttribute) {
      profileAttribute = argument;
    }
  }

  @override
  void onInit() {
    _getBottomsheetParameter();
    _initializationBottomSheet();
    super.onInit();
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
