import 'dart:developer' as dev;
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/models/screen_parameters/turn_by_turn_map_navigation_screen_parameter.dart';
import 'package:waka/services/firebase.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/services/profile_service.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/constants/routes.dart';

class AppHelper {
  static String getFirstSafeString(
    List<String> values, {
    String defaultValue = '',
  }) =>
      values.firstOrNull ?? defaultValue;

  static void showSnackBar(String message, {BuildContext? bcontext}) {
    final BuildContext? context = bcontext ?? Get.context;
    if (context != null) {
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  static bool isLoggedIn() {
    final localStorageService = Get.find<AppLocalStorageService>();
    return localStorageService.isLoggedIn();
  }

  static bool isNotLoggedIn() {
    final localStorageService = Get.find<AppLocalStorageService>();
    return localStorageService.isNotLoggedIn();
  }

  static void goToLoginScreenWithMessage({
    String message = 'Please login to use this feature',
  }) {
    if (message.isNotEmpty) {
      AppHelper.showSnackBar(message);
    }
    Get.toNamed(AppRoutes.login);
  }

  static void getBackToHomePage() {
    Get.until((route) => Get.currentRoute == AppRoutes.homeNavigator);
  }

  static Future<void> logout() async {
    await clearSessionDetails();
    getBackToHomePage();
  }

  static Future<void> clearSessionDetails() async {
    final localStorageService = Get.find<AppLocalStorageService>();
    await AppFirebaseService.removeCurrentFcmTokenFromBackend();
    await localStorageService.removeUserToken();
    await localStorageService.removeUserDetails();
    final profileService = Get.find<ProfileService>();
    profileService.profile = ProfileDetails.empty();
  }

  static Future<bool> openURLInBrowser(String url) async {
    try {
      return await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      dev.log(e.toString());
      dev.log('Failed to open link. Error: ${e.toString()}');
      return false;
    }
  }

  static Future<bool> openMail({required String emailAddress}) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: emailAddress,
    );
    try {
      return await launchUrl(emailLaunchUri);
    } catch (e) {
      dev.log(e.toString());
      dev.log('Failed to open email. Error: ${e.toString()}');
      return false;
    }
  }

  static Future<bool> openPhoneNumber(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    try {
      return await launchUrl(launchUri);
    } catch (e) {
      dev.log(e.toString());
      dev.log('Failed to open phone number. Error: ${e.toString()}');
      return false;
    }
  }

  static String getFormattedAmount(double amount) =>
      AppConstants.appNumberFormat.format(amount);

  static Future<dynamic> showDialog({
    required Widget child,
    bool barrierDismissible = true,
    dynamic argument,
  }) async =>
      Get.dialog(
        child,
        barrierDismissible: barrierDismissible,
        arguments: argument,
      );

  static Future<dynamic> showModalBottomSheet({
    required Widget child,
    bool isDismissable = true,
    dynamic argument,
    bool isScrollable = false,
  }) async =>
      Get.bottomSheet(
        child,
        isDismissible: isDismissable,
        settings: RouteSettings(arguments: argument),
        backgroundColor: Colors.white,
        isScrollControlled: isScrollable,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
      );

  static bool validateUserLoggedIn({
    String message = 'Please login to use this feature',
  }) {
    if (AppHelper.isNotLoggedIn()) {
      AppHelper.goToLoginScreenWithMessage(message: message);
      return false;
    }
    return true;
  }

  static int getRandom6DigitGeneratedNumber() {
    Random rnd = Random(DateTime.now().millisecondsSinceEpoch);
    double next = rnd.nextDouble() * 1000000;
    while (next < 100000) {
      next *= 10;
    }
    return next.toInt();
  }

  static void after1Frame(
    void Function(Duration timeStamp) onAfterPost1Frame,
  ) =>
      WidgetsBinding.instance.addPostFrameCallback(onAfterPost1Frame);

  static Future<bool> copyToClipboard(String text) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
      return true;
    } catch (_) {
      return false;
    }
  }

/*   static Future<ShareResult?> shareText(
      {required String text, String? subject}) async {
    try {
      return Share.share(text);
    } catch (e) {
      dev.log(e.toString());
      return null;
    }
  } */

  static void showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColor.button,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static Future<void> openGoogleMapNavigation({
    required LocationPosition origin,
    required LocationPosition destination,
    String destinationPlaceName = '',
  }) async {
/*     return await AppHelper.openURLInBrowser(
      'https://www.google.com/maps/dir/?api=1&origin=${origin.lat},${origin.lng}&destination=${destination.lat},${destination.lng}',
    ); */
    Get.toNamed(
      AppRoutes.turnByTurnNavigation,
      arguments: TurnByTurnMapNavigationScreenParameter(
        destinationPosition: destination,
        destinationPlaceName: destinationPlaceName,
      ),
    );
  }

  static String getGooglePlacePhotoURL({
    required String photoReferenceID,
    required int maxWidth,
  }) {
    final uri = Uri.parse(AppConstants.googleMapBaseURL).replace(
      path: 'maps/api/place/photo',
      queryParameters: {
        'photo_reference': photoReferenceID,
        'key': AppConstants.googleAPIKey,
        'maxwidth': maxWidth.toString(),
      },
    );
    return uri.toString();
  }
}
