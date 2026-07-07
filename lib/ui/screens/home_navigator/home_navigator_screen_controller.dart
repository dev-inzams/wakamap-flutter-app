import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:waka/models/api_responses/advertise_details/advertise_details.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/services/firebase.dart';
import 'package:waka/services/app_link_service.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/services/notification_service.dart';
import 'package:waka/services/polling_result_upload_queue_service.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/ui/bottomsheets/place_code/place_code_bottomsheet.dart';
import 'package:waka/ui/dialogs/advertisement/advertisement_dialog.dart';
import 'package:waka/ui/dialogs/connect_place_code/connect_place_code_dialog.dart';
import 'package:waka/ui/screens/home_navigator/home/home_screen_controller.dart';
import 'package:waka/ui/screens/home_navigator/notification/notification_screen_controller.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/helpers/helper.dart';

class HomeNavigatorScreenController extends GetxController {
  int advertiseMaxCounter = 3;
  // late RandomIntervalTimer advertisementTimer;
  Timer advertisementTimer = Timer(const Duration(seconds: 1), () {});
  final localStorageService = Get.find<AppLocalStorageService>();
  final profileService = Get.find<ProfileService>();
  StreamSubscription<ProfileDetails>? profileListener;
  StreamSubscription<NotificationResponse>? notificationResponseListener;

  ProfileDetails get profile => profileService.profile;
  String get titleText => switch (currentIndex) {
        0 => 'Show ya way!',
        1 => 'Booth',
        2 => 'Results',
        _ => ''
      };
  bool _isCenterNavTabActive = false;
  bool get isCenterNavTabActive => _isCenterNavTabActive;
  set isCenterNavTabActive(bool value) {
    _isCenterNavTabActive = value;
    update();
  }

  int _currentIndex = 0;
  final Set<int> _loadedPageIndexes = {0};
  int get currentIndex => _currentIndex;
  set currentIndex(int value) {
    _currentIndex = value;
    _loadedPageIndexes.add(value);
    update();
  }

  bool isPageLoaded(int index) => _loadedPageIndexes.contains(index);

  void showPlaceCodeBottomSheet() {
    AppHelper.showModalBottomSheet(
      child: PlaceCodeBottomsheet(),
      isScrollable: true,
    );
  }

  void onHomeBottomNavbarButtonTap() async {
    currentIndex = 0;
    if (HomeScreenController
            .homeScreenController?.panelController.isPanelShown ==
        true) {
      await HomeScreenController.homeScreenController
          ?.removeNearestSuggestionLocationMapMarker();
      isCenterNavTabActive = false;
      await HomeScreenController.homeScreenController?.panelController.hide();
      update();
    }
  }

  void onResultsBottomNavbarButtonTap() async {
    if (AppHelper.validateUserLoggedIn() == false) {
      return;
    }
    currentIndex = 2;
  }

  void onCenterLocationBottomNavbarButtonTap() {
/*     if (AppHelper.validateUserLoggedIn() == false) {
      return;
    } */
    HomeScreenController.homeScreenController?.showCenterBottomSheet();
  }

  void onPlaceCodeBottomNavbarButtonTap() {
    if (AppHelper.validateUserLoggedIn() == false) {
      return;
    }
    showPlaceCodeBottomSheet();
  }

  void onConnectWithFriendsTap() {
    if (AppHelper.validateUserLoggedIn() == false) {
      return;
    }
    Get.back();
    Future<void>.delayed(const Duration(milliseconds: 180), () async {
      await AppHelper.showDialog(child: const ConnectPlaceCodeDialog());
    });
  }

  void onBoothBottomNavbarButtonTap() {
    if (AppHelper.validateUserLoggedIn() == false) {
      return;
    }
    currentIndex = 1;
  }

  void onNotificationIconTap() {
    if (AppHelper.validateUserLoggedIn() == false) {
      return;
    }
    Get.toNamed(AppRoutes.notification);
  }

  Future<void> getProfileDetails() async {
    if (AppHelper.isNotLoggedIn()) {
      return;
    }
    await profileService.refreshProfileDetails();
    update();
  }

  bool _isValidTimeToShowAdvertisement() {
    if (Get.isDialogOpen ?? true) {
      return false;
    }
    if (Get.currentRoute != AppRoutes.homeNavigator) {
      return false;
    }
/*     if (AppHelper.isNotLoggedIn()) {
      return false;
    } */
    return true;
  }

  void onAdvertisementTimerTriggered() {
    if (_isValidTimeToShowAdvertisement()) {
      getAdvertisement();
    }
  }

  Future<void> getAdvertisement() async {
    final response = await APIRepo.getAdvertisement();
    if (response?.error ?? true) {
      return;
    }
    _showAdvertisement(response!.data);
  }

  Future<void> _showAdvertisement(AdvertiseDetails advertisement) async {
    AppHelper.showDialog(
      child: AdvertisementDialog(),
      barrierDismissible: false,
      argument: advertisement,
    );
  }

  void _startAdvertiseTimer() {
    advertisementTimer = Timer.periodic(
      const Duration(minutes: 4),
      (timer) {
        if (timer.tick > advertiseMaxCounter) {
          timer.cancel();
          return;
        }
        onAdvertisementTimerTriggered();
      },
    );
  }

  void _cancelAdvertisementTimer() {
    // advertisementTimer.stop();
    if (advertisementTimer.isActive) {
      advertisementTimer.cancel();
    }
  }

  void onProfilePictureTap() {
    if (AppHelper.validateUserLoggedIn(
          message: 'Please login to see your profile',
        ) ==
        false) {
      return;
    }
    Get.toNamed(AppRoutes.profile);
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

    if (notificationResponseListener == null) {
      notificationResponseListener =
          AppNotificationService.notificationResponse.listen(
        (p0) {},
      );
      notificationResponseListener?.onData(
        (data) {
          // onNotificationBottomNavbarButtonTap();
        },
      );
    }
  }

  Future<void> _detachListeners() async {
    await profileListener?.cancel();
    profileListener = null;
    await notificationResponseListener?.cancel();
    notificationResponseListener = null;
  }

  @override
  void onInit() {
    super.onInit();
    getProfileDetails();
    Future.delayed(
      const Duration(seconds: 5),
      () {
        onAdvertisementTimerTriggered();
      },
    );
    _startAdvertiseTimer();
/*     advertisementTimer = RandomIntervalTimer(
      minMinutes: 4,
      maxMinutes: 8,
      onTrigger: onAdvertisementTimerTriggered,
    );
    advertisementTimer.start(); */
    _attachListeners();
    AppFirebaseService.requestNotificationPermission();
/*     AppHelper.after1Frame(
      (timeStamp) =>
          HomeScreenController.homeScreenController?.panelController.hide(),
    ); */
  }

  @override
  void onReady() {
    HomeScreenController.homeScreenController?.panelController.hide();
    unawaited(AppLinkService.instance.processPendingLink());
    if (AppHelper.isLoggedIn()) {
      NotificationScreenController.instance?.notificationsPagingController
          .refresh();
      if (Get.isRegistered<PollingResultUploadQueueService>()) {
        unawaited(
          Get.find<PollingResultUploadQueueService>().processQueue(
            showNotifications: true,
          ),
        );
      }
    }
    super.onReady();
  }

  @override
  void onClose() {
    _detachListeners();
    _cancelAdvertisementTimer();
    super.onClose();
  }

  static HomeNavigatorScreenController? get instance {
    try {
      return Get.find<HomeNavigatorScreenController>();
    } catch (e) {
      return null;
    }
  }
}
