import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/ui/screens/home_navigator/home/home_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/dialogs.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/google_api_repo.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

class PlaceCodeBottomsheetController extends GetxController {
  TextEditingController addressController = TextEditingController();
  TextEditingController codeController = TextEditingController();
  TextEditingController shareLinkController = TextEditingController();
  LocationPosition get currentLocation =>
      AppSingleton.instance.lastCurrentLocation;
  String generatedPlaceCode = '';
  String generatedShareLink = '';
  String currentLocationAddress = '';
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  bool _isLocationLoading = false;
  bool get isLocationLoading => _isLocationLoading;
  set isLocationLoading(bool value) {
    _isLocationLoading = value;
    update();
  }

  bool get shouldDisableGenerateCodeButton => currentLocationAddress.isEmpty;
  bool get shouldDisableCopyPlaceCode => generatedPlaceCode.isEmpty;
  bool get shouldDisableSharePlaceCode => shouldDisableCopyPlaceCode;

  void onGenerateCodeButtonTap() {
    generatePlaceCode();
  }

  Future<void> onCopyShareLinkButtonTap() async {
    if (generatedShareLink.isEmpty) {
      return;
    }
    final copied = await AppHelper.copyToClipboard(generatedShareLink);
    if (!copied) {
      AppDialog.showErrorDialog(messageText: 'Failed to copy share link');
      return;
    }
    AppHelper.showToast('Share link copied to clipboard');
  }

  Future<void> onShareLinkButtonTap(BuildContext context) async {
    if (generatedShareLink.isEmpty) {
      return;
    }

    try {
      final renderBox = context.findRenderObject();
      final shareOrigin = renderBox is RenderBox
          ? renderBox.localToGlobal(Offset.zero) & renderBox.size
          : null;
      await SharePlus.instance.share(
        ShareParams(
          subject: 'Connect with me on WakaMap',
          text:
              'Open this place in WakaMap and connect with me:\n$generatedShareLink',
          sharePositionOrigin: shareOrigin,
        ),
      );
    } catch (_) {
      AppDialog.showErrorDialog(messageText: 'Failed to share link');
    }
  }

  void onCloseButtonTap() {
    Get.back();
  }

  Future<void> generatePlaceCode() async {
    isLoading = true;
    final response = await APIRepo.generatePlaceCode(
      requestBody: {
        'address': currentLocationAddress,
        'location': {
          'lat': currentLocation.lat,
          'lng': currentLocation.lng,
        },
      },
    );
    isLoading = false;
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        generatePlaceCode();
        return;
      }
      return;
    }
    if (response!.data.isEmpty) {
      APIHelper.onFailure('Place code not found');
      return;
    }

    // On sucesss
    AppHelper.showToast(response.message);
    generatedPlaceCode = response.data.placeCode;
    generatedShareLink = response.data.shareUrl.isNotEmpty
        ? response.data.shareUrl
        : AppConstants.placeCodeShareUri(generatedPlaceCode).toString();
    codeController.text = generatedPlaceCode;
    shareLinkController.text = generatedShareLink;
    update();
  }

  Future<void> getLocationAddress(LocationPosition position) async {
    isLocationLoading = true;
    final response = await GoogleAPIRepo.reverseGeocoding(
      queries: {
        'latlng': '${position.lat},${position.lng}',
        'key': AppConstants.googleAPIKey,
      },
    );
    isLocationLoading = false;
    if (response == null) {
      AppDialog.showErrorDialog(messageText: 'Failed to get address');
      return;
    }
    try {
      final address = response['results'][0]['formatted_address'];
      if (address is! String) {
        return;
      }
      currentLocationAddress = address;
      addressController.text = address;
      update();
    } catch (e) {
      AppDialog.showErrorDialog(
        messageText:
            '${AppUIConstants.somethingWentWrongAppendableMessage} getting address',
      );
      return;
    }
  }

  Future<void> refreshCurrentLocation() async {
/*     final position = await AppMapHelper.getCurrentLocation();
    if (position == null ||
        (position.latitude == null) ||
        (position.longitude == null)) {
      return;
    }
    currentLocation =
        LocationPosition(lat: position.latitude!, lng: position.longitude!);
    AppSingleton.instance.lastCurrentLocation = currentLocation; */
    isLocationLoading = true;
    final location = await HomeScreenController.homeScreenController
        ?.getMyLocationAndShowOnMap();
    isLocationLoading = false;
    if (location == null) {
      return;
    }
    if (location.isUnset) {
      return;
    }
    await getLocationAddress(location);
  }

  @override
  void onInit() {
    if (currentLocation.isSet) {
      getLocationAddress(currentLocation);
    }
    super.onInit();
  }

  @override
  void onClose() {
    addressController.dispose();
    codeController.dispose();
    shareLinkController.dispose();
    super.onClose();
  }
}
