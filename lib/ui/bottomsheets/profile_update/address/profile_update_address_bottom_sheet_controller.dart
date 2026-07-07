import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:waka/models/enums/ui/profile_attribute.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/extensions/text_editing_controller.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

class ProfileUpdateAddressBottomSheetController extends GetxController {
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
    final fieldKey = _getAddressFieldKey(profileAttribute);
    if (fieldKey == null) {
      AppHelper.showSnackBar('Unsupported address field');
      return;
    }

    final value = textController.trimmedText;
    if (value == _initialValue) {
      Get.back(result: false);
      return;
    }

    isLoading = true;
    final response = await APIRepo.updateProfile(
      requestBody: {
        'address': {fieldKey: value},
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
      case ProfileAttribute.addressCity:
        textFieldLabel = 'City';
        textFieldHint = 'Your city name';
        textController.text = profile.address.city;
        _initialValue = profile.address.city;
        break;
      case ProfileAttribute.addressCountry:
        textFieldLabel = 'Country';
        textFieldHint = 'Your country name';
        textController.text = profile.address.country;
        _initialValue = profile.address.country;
        break;
      case ProfileAttribute.addressParmanent:
        textFieldLabel = 'Permanent';
        textFieldHint = 'Your permanent address';
        textController.text = profile.address.permanent;
        _initialValue = profile.address.permanent;
        break;
      case ProfileAttribute.addressPresent:
        textFieldLabel = 'Present';
        textFieldHint = 'Your present address';
        textController.text = profile.address.present;
        _initialValue = profile.address.present;
        break;
      case ProfileAttribute.addressState:
        textFieldLabel = 'State';
        textFieldHint = 'Your state name';
        textController.text = profile.address.state;
        _initialValue = profile.address.state;
        break;
      case ProfileAttribute.addressZipCode:
        textFieldLabel = 'Zip code';
        textFieldHint = 'Your address zip code';
        textController.text = profile.address.zipCode;
        _initialValue = profile.address.zipCode;
        break;
      default:
    }
  }

  String? _getAddressFieldKey(ProfileAttribute attribute) =>
      switch (attribute) {
        ProfileAttribute.addressCity => 'city',
        ProfileAttribute.addressCountry => 'country',
        ProfileAttribute.addressParmanent => 'permanent',
        ProfileAttribute.addressPresent => 'present',
        ProfileAttribute.addressState => 'state',
        ProfileAttribute.addressZipCode => 'zip_code',
        _ => null,
      };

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
