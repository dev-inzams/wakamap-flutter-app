import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:waka/models/enums/ui/profile_attribute.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/extensions/text_editing_controller.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

class ProfileUpdateSocialLinksBottomSheetController extends GetxController {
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
    final value = textController.trimmedText;
    if (value.isEmpty) {
      return true;
    }

    if (_normalizeSocialUrl(value) == null) {
      AppHelper.showSnackBar('Please enter a valid URL');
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
    final fieldKey = _getSocialFieldKey(profileAttribute);
    if (fieldKey == null) {
      AppHelper.showSnackBar('Unsupported social field');
      return;
    }

    final normalized = _normalizeSocialUrl(textController.trimmedText) ?? '';
    if (normalized == _initialValue) {
      Get.back(result: false);
      return;
    }

    isLoading = true;
    final response = await APIRepo.updateProfile(
      requestBody: {
        'social_links': {fieldKey: normalized},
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
      case ProfileAttribute.socialFacebook:
        textFieldLabel = 'Facebook';
        textFieldHint = 'Your Facebook URL';
        textController.text = profile.socialLinks.facebook;
        _initialValue = profile.socialLinks.facebook;
        break;
      case ProfileAttribute.socialTwitter:
        textFieldLabel = 'Twitter';
        textFieldHint = 'Your Twitter URL';
        textController.text = profile.socialLinks.twitter;
        _initialValue = profile.socialLinks.twitter;
        break;
      case ProfileAttribute.socialInstagram:
        textFieldLabel = 'Instagram';
        textFieldHint = 'Your Instagram URL';
        textController.text = profile.socialLinks.instagram;
        _initialValue = profile.socialLinks.instagram;
        break;
      case ProfileAttribute.socialLinkedIn:
        textFieldLabel = 'LinkedIn';
        textFieldHint = 'Your LinkedIn URL';
        textController.text = profile.socialLinks.linkedin;
        _initialValue = profile.socialLinks.linkedin;
        break;
      case ProfileAttribute.socialYoutube:
        textFieldLabel = 'Youtube';
        textFieldHint = 'Your Youtube URL';
        textController.text = profile.socialLinks.youtube;
        _initialValue = profile.socialLinks.youtube;
        break;
      default:
    }
  }

  String? _getSocialFieldKey(ProfileAttribute attribute) => switch (attribute) {
        ProfileAttribute.socialFacebook => 'facebook',
        ProfileAttribute.socialTwitter => 'twitter',
        ProfileAttribute.socialInstagram => 'instagram',
        ProfileAttribute.socialLinkedIn => 'linkedin',
        ProfileAttribute.socialYoutube => 'youtube',
        _ => null,
      };

  String? _normalizeSocialUrl(String input) {
    final value = input.trim();
    if (value.isEmpty) {
      return '';
    }

    final withScheme =
        value.startsWith('http://') || value.startsWith('https://')
            ? value
            : 'https://$value';

    final uri = Uri.tryParse(withScheme);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      return null;
    }

    return withScheme;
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
