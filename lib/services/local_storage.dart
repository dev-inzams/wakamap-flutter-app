import 'dart:convert';
import 'dart:developer';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/api_responses/settings_details.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/constants/local_storage_keys.dart';

class AppLocalStorageService extends GetxService {
  late Box hiveBox;
  final GetStorage getStorage = GetStorage('waka_get_storage');

  dynamic _getFromGetStorage(String key) {
    try {
      return getStorage.read(key);
    } catch (e) {
      return null;
    }
  }

  Future<void> _saveToGetStorage(String key, Object value) async {
    try {
      await getStorage.write(key, value);
    } catch (e) {
      log('Error while setting local storage. Error: $e');
    }
  }

  Future<void> _removeFromGetStorage(String key) async {
    try {
      await getStorage.remove(key);
    } catch (e) {
      log('Error while removing local storage. Error: $e');
    }
  }

  Future<void> saveCountryCode(CountryCode countryCode) async =>
      _saveToGetStorage(
        LocalStorageKeys.defaultCountryShortCode,
        countryCode.code ?? '',
      );

  CountryCode getSavedCountryCode({CountryCode? defaultValue}) {
    final savedCountryShortCode =
        _getFromGetStorage(LocalStorageKeys.defaultCountryShortCode);
    if (savedCountryShortCode is! String) {
      return defaultValue ?? AppConstants.defaultCountryCode;
    }
    return CountryCode.fromCountryCode(savedCountryShortCode);
  }

  String getUserToken() {
    final userToken = _getFromGetStorage(LocalStorageKeys.userToken);
    if (userToken is! String) {
      return '';
    }
    return userToken;
  }

  Future<void> saveSettingsDetails(SettingsDetails countryCode) async =>
      _saveToGetStorage(
        LocalStorageKeys.settings,
        jsonEncode(countryCode.toJson()),
      );

  SettingsDetails getSavedSettingsDetails() {
    final savedSettingsDetails = _getFromGetStorage(LocalStorageKeys.settings);
    if (savedSettingsDetails is! String) {
      return SettingsDetails();
    }
    try {
      return SettingsDetails.getSafeObject(jsonDecode(savedSettingsDetails));
    } catch (e) {
      return SettingsDetails();
    }
  }

  Future<void> saveLastCurrentLocation(LocationPosition countryCode) async =>
      _saveToGetStorage(
        LocalStorageKeys.lastCurrentLocation,
        jsonEncode(countryCode.toJson()),
      );

  LocationPosition getSavedLastCurrentLocaiton() {
    final savedSettingsDetails =
        _getFromGetStorage(LocalStorageKeys.lastCurrentLocation);
    if (savedSettingsDetails is! String) {
      return LocationPosition();
    }
    try {
      return LocationPosition.getSafeObject(jsonDecode(savedSettingsDetails));
    } catch (e) {
      return LocationPosition();
    }
  }

  bool isLoggedIn() => getUserToken().isNotEmpty;
  bool isNotLoggedIn() => isLoggedIn() == false;

  Future<void> saveUserToken(String token) async =>
      _saveToGetStorage(LocalStorageKeys.userToken, token);

  Future<void> removeUserToken() async =>
      _removeFromGetStorage(LocalStorageKeys.userToken);

  ProfileDetails getUserDetails() {
    final userJsonString = _getFromGetStorage(LocalStorageKeys.userDetails);
    if (userJsonString is! String) {
      return ProfileDetails.empty();
    }
    try {
      return ProfileDetails.getSafeObject(jsonDecode(userJsonString));
    } catch (_) {
      return ProfileDetails.empty();
    }
  }

  Future<void> saveUserDetails(ProfileDetails profile) async =>
      _saveToGetStorage(
        LocalStorageKeys.userDetails,
        jsonEncode(profile.toJson()),
      );

  Future<void> removeUserDetails() async =>
      _removeFromGetStorage(LocalStorageKeys.userDetails);

  bool getIsIntroVisited() {
    final isIntroVisitedFromStorage =
        _getFromGetStorage(LocalStorageKeys.isIntroVisited);
    if (isIntroVisitedFromStorage is! bool) {
      return false;
    }
    return isIntroVisitedFromStorage;
  }

  Future<void> saveIsIntroVisited(bool isIntroVisited) async =>
      _saveToGetStorage(LocalStorageKeys.isIntroVisited, isIntroVisited);

  static Future<AppLocalStorageService> init() async {
    final instance = AppLocalStorageService();
    await Future.wait([
      instance.getStorage.initStorage,
      _initializeHive(instance),
    ]);
    return instance;
  }

  static Future<void> _initializeHive(
    AppLocalStorageService instance,
  ) async {
    await Hive.initFlutter();
    instance.hiveBox = await Hive.openBox('waka_hive');
  }
}
