import 'dart:async';

import 'package:get/get.dart';
import 'package:waka/models/enums/ui/profile_attribute.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/ui/bottomsheets/profile_update/address/profile_update_address_bottom_sheet.dart';
import 'package:waka/ui/bottomsheets/profile_update/gender/profile_update_gender_bottom_sheet.dart';
import 'package:waka/ui/bottomsheets/profile_update/social_links/profile_update_social_links_bottom_sheet.dart';
import 'package:waka/ui/bottomsheets/profile_update/text_field/profile_update_text_field_bottom_sheet.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/image_picker_helper.dart';

class ProfileScreenController extends GetxController {
  final profileService = Get.find<ProfileService>();
  dynamic profilePictureData;
  ProfileDetails get profile => profileService.profile;
  StreamSubscription<ProfileDetails>? profileListener;
  bool _isUploading = false;
  bool get isUploading => _isUploading;
  set isUploading(bool value) {
    _isUploading = value;
    update();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  void onProfileCameraButtonTap() async {
    if (isUploading || isLoading) {
      return;
    }
    isUploading = true;
    final image =
        await ImagePickerHelper.pickThenUploadImage(fileName: 'profile');
    isUploading = false;
    if (image.isEmpty) {
      return;
    }
    profilePictureData = image;
    update();
    _updateProfileImage();
  }

  void onNameProfileButtonTap() async {
    await AppHelper.showModalBottomSheet(
      isScrollable: true,
      child: ProfileUpdateTextFieldBottomSheet(),
      argument: ProfileAttribute.name,
    );
  }

  void onEmailButtonTap() {
    AppHelper.showSnackBar('Sorry. You can not change email for now');
  }

  void onPhoneButtonTap() {
    AppHelper.showSnackBar('Sorry. You can not change phone number for now');
  }

  void onAddressCityButtonTap() async {
    await _updateProfileAddressSection(attribute: ProfileAttribute.addressCity);
  }

  void onAddressCountryButtonTap() async {
    await _updateProfileAddressSection(
      attribute: ProfileAttribute.addressCountry,
    );
  }

  void onAddressPresentButtonTap() async {
    await _updateProfileAddressSection(
      attribute: ProfileAttribute.addressPresent,
    );
  }

  void onAddressPermanentButtonTap() async {
    await _updateProfileAddressSection(
      attribute: ProfileAttribute.addressParmanent,
    );
  }

  void onAddressStateButtonTap() async {
    await _updateProfileAddressSection(
      attribute: ProfileAttribute.addressState,
    );
  }

  void onAddressZipCodeButtonTap() async {
    await _updateProfileAddressSection(
      attribute: ProfileAttribute.addressZipCode,
    );
  }

  void onSocialFacebookButtonTap() async {
    await _updateProfileSocialSection(
      attribute: ProfileAttribute.socialFacebook,
    );
  }

  void onSocialTwitterButtonTap() async {
    await _updateProfileSocialSection(
      attribute: ProfileAttribute.socialTwitter,
    );
  }

  void onSocialInstagramButtonTap() async {
    await _updateProfileSocialSection(
      attribute: ProfileAttribute.socialInstagram,
    );
  }

  void onSocialLinkedInButtonTap() async {
    await _updateProfileSocialSection(
      attribute: ProfileAttribute.socialLinkedIn,
    );
  }

  void onSocialYoutubeButtonTap() async {
    await _updateProfileSocialSection(
      attribute: ProfileAttribute.socialYoutube,
    );
  }

  Future<void> _updateProfileAddressSection({
    required ProfileAttribute attribute,
  }) async {
    await AppHelper.showModalBottomSheet(
      isScrollable: true,
      child: ProfileUpdateAddressBottomSheet(),
      argument: attribute,
    );
  }

  Future<void> _updateProfileSocialSection({
    required ProfileAttribute attribute,
  }) async {
    await AppHelper.showModalBottomSheet(
      isScrollable: true,
      child: ProfileUpdateSocialLinksBottomSheet(),
      argument: attribute,
    );
  }

  void onGenderProfileButtonTap() async {
    await AppHelper.showModalBottomSheet(
      child: ProfileUpdateGenderBottomSheet(),
    );
  }

  Future<void> _updateProfileImage() async {
    if (isLoading) {
      return;
    }
    isLoading = true;
    final response = await APIRepo.updateProfile(
      requestBody: {
        'image': profilePictureData,
      },
    );
    isLoading = false;
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        await _updateProfileImage();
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
  }

  void _attachListeners() {
    if (profileListener == null) {
      profileListener = profileService.profileRX.listen(
        (p0) {},
      );
      profileListener?.onData(
        (data) {
          update();
        },
      );
    }
  }

  Future<void> _detachListeners() async {
    await profileListener?.cancel();
    profileListener = null;
  }

  @override
  void onInit() {
    _attachListeners();
    profilePictureData = profile.image.isEmpty ? null : profile.image;
    super.onInit();
  }

  @override
  void onClose() {
    _detachListeners();
    super.onClose();
  }
}
