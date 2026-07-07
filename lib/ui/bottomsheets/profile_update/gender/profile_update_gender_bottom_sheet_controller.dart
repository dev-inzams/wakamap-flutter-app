import 'package:get/get.dart';
import 'package:waka/models/enums/gender.dart';
import 'package:waka/models/enums/ui/profile_attribute.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

class ProfileUpdateGenderBottomSheetController extends GetxController {
  final profileService = Get.find<ProfileService>();
  Gender? selectedGender;
  ProfileDetails get profile => profileService.profile;
  ProfileAttribute profileAttribute = ProfileAttribute.unknown;
  String textFieldLabel = '';
  String textFieldHint = '';
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  bool _validateProfileUpdate() {
    if (selectedGender == null) {
      AppHelper.showSnackBar('Please select a gender');
      return false;
    }
    return true;
  }

  void onGenderChanged(Gender? gender) {
    selectedGender = gender;
    update();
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
    if (selectedGender == profile.genderAsEnum) {
      Get.back(result: false);
      return;
    }
    isLoading = true;
    final response = await APIRepo.updateProfile(
      requestBody: {
        'gender': selectedGender?.value,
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
    selectedGender = Gender.list.contains(profile.genderAsEnum)
        ? profile.genderAsEnum
        : null;
  }

  @override
  void onInit() {
    _initializationBottomSheet();
    super.onInit();
  }
}
