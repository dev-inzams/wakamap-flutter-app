import 'package:get/get.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/utils/api_repo.dart';

class ProfileService extends GetxService {
  static const Duration _freshProfileWindow = Duration(seconds: 90);

  final Rx<ProfileDetails> profileRX =
      Rx<ProfileDetails>(ProfileDetails.empty());
  Future<bool>? _refreshInFlight;
  DateTime? _lastSuccessfulRefreshAt;
  ProfileDetails get profile => profileRX.value;
  set profile(ProfileDetails value) {
    profileRX.value = value;
  }

  Future<void> persistProfile(ProfileDetails value) async {
    final localStorage = Get.find<AppLocalStorageService>();
    await localStorage.saveUserDetails(value);
    profile = value;
    markProfileFresh();
  }

  void markProfileFresh() {
    _lastSuccessfulRefreshAt = DateTime.now();
  }

  static Future<ProfileService> init() async {
    final instance = ProfileService();
    final localStorage = Get.find<AppLocalStorageService>();
    instance.profile = localStorage.getUserDetails();
    return instance;
  }

  Future<bool> refreshProfileDetails({bool force = false}) {
    if (!force && profile.isNotEmpty && _isProfileFresh) {
      return Future.value(true);
    }

    final inFlight = _refreshInFlight;
    if (inFlight != null) {
      return inFlight;
    }

    final future = _refreshProfileDetailsInternal();
    _refreshInFlight = future;

    return future.whenComplete(() {
      if (identical(_refreshInFlight, future)) {
        _refreshInFlight = null;
      }
    });
  }

  Future<bool> _refreshProfileDetailsInternal() async {
    final localStorageService = Get.find<AppLocalStorageService>();
    final response = await APIRepo.getProfileDetails();
    if (response?.error ?? true) {
      // APIHelper.onError(response?.errorMessage);
      // User token expired
      if (response?.statusCode == 401) {
        await localStorageService.removeUserToken();
        await localStorageService.removeUserDetails();
        profile = ProfileDetails.empty();
      }
      return false;
    }

    // On sucesss
    await persistProfile(response!.data);
    return true;
  }

  bool get _isProfileFresh {
    final lastSuccessfulRefreshAt = _lastSuccessfulRefreshAt;
    return lastSuccessfulRefreshAt != null &&
        DateTime.now().difference(lastSuccessfulRefreshAt) <
            _freshProfileWindow;
  }
}
