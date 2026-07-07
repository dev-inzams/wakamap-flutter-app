import 'package:country_code_picker/country_code_picker.dart';
import 'package:get/get.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/api_responses/settings_details.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/services/notification_service.dart';
import 'package:waka/services/polling_result_upload_queue_service.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/ui/widgets/core_widgets/dialogs.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:location/location.dart' as loc;
import 'package:waka/utils/helpers/api_helper.dart';

class AppSingleton {
  static AppSingleton? _instance;
  AppSingleton._();
  static AppSingleton get instance => _instance ??= AppSingleton._();

  final loc.Location location = loc.Location();
  LocationPosition lastCurrentLocation = LocationPosition();
  SettingsDetails settingsDetails = SettingsDetails();
  CameraPosition defaultCameraPosition = AppConstants.defaultMapCameraPosition;
  CountryCode currentCountryCode = AppConstants.defaultCountryCode;

/*   Future<void> _saveCountryCodeToLocalStorage(CountryCode value) async {
    final localStorage = Get.find<AppLocalStorageService>();
    await localStorage.saveCountryCode(value);
  } */

/*   void _getSavedCountryCode() {
    final localStorage = Get.find<AppLocalStorageService>();
    currentCountryCode = localStorage.getSavedCountryCode();
  } */

  Future<void> _saveSettingsDetails(SettingsDetails settings) async {
    final localStorage = Get.find<AppLocalStorageService>();
    await localStorage.saveSettingsDetails(settings);
  }

  void _getSavedSettings() {
    final localStorage = Get.find<AppLocalStorageService>();
    settingsDetails = localStorage.getSavedSettingsDetails();
  }

  Future<void> _initializeServicesFromSplash() async {
    await Get.putAsync(() async => AppLocalStorageService.init());
    await Get.putAsync(() async => ProfileService.init());
    await Get.putAsync(() async => PollingResultUploadQueueService.init());
  }

  Future<void> initializationsFromSplash() async {
    await _initializeServicesFromSplash();
    // _getSavedCountryCode();
    await _fetchSettingsDetails();
    final localStorage = Get.find<AppLocalStorageService>();
    lastCurrentLocation = localStorage.getSavedLastCurrentLocaiton();
    if (lastCurrentLocation.isSet) {
      defaultCameraPosition = CameraPosition(
        target: LatLng(
          latitude: lastCurrentLocation.lat,
          longitude: lastCurrentLocation.lng,
        ),
        zoom: AppConstants.defaultMapZoomLevel,
      );
    }
  }

  Future<void> _fetchSettingsDetails() async {
    _getSavedSettings();
    if (settingsDetails.isEmpty) {
      if (await APIHelper.isConnectedInternet() == false) {
        final result = await AppDialog.showErrorDialog(
          isDismissable: false,
          titleText: 'No internet connection!',
          messageText:
              'Internet connection is needed for the first time. Please connect to internet to continue',
        );
        if (result is bool && result) {
          await _fetchSettingsDetails();
        }
      }
      await refreshSettingsDetails();
    } else {
      refreshSettingsDetails();
    }
  }

  Future<void> _initializeServicesFromMain() async {}

  Future<void> initializationsFromMain() async {
    _initializeServicesFromMain();
    await AppNotificationService.init();
  }

  Future<bool> refreshSettingsDetails() async {
    final response = await APIRepo.getSiteSettings();
    if (response?.error ?? true) {
      return false;
    }
    settingsDetails = response!.data;
    _saveSettingsDetails(settingsDetails);
    return true;
  }
}
