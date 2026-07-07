import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

class AppLinkService {
  AppLinkService._();

  static final AppLinkService instance = AppLinkService._();

  AppLinks? _appLinks;
  StreamSubscription<Uri>? _linkSubscription;
  String _pendingPlaceCode = '';
  bool _isProcessing = false;

  Future<void> initialize() async {
    if (_linkSubscription != null) {
      return;
    }

    _appLinks = AppLinks();
    _linkSubscription = _appLinks!.uriLinkStream.listen(
      _onIncomingUri,
      onError: (_) {},
    );
  }

  void _onIncomingUri(Uri uri) {
    final placeCode = extractPlaceCode(uri);
    if (placeCode == null) {
      return;
    }

    _pendingPlaceCode = placeCode;
    _schedulePendingLinkProcessing();
  }

  static String? extractPlaceCode(Uri uri) {
    final isWebLink = (uri.scheme == 'https' || uri.scheme == 'http') &&
        (uri.host == 'wakamap.com' || uri.host == 'www.wakamap.com') &&
        uri.pathSegments.length >= 2 &&
        uri.pathSegments.first.toLowerCase() == 'connect';
    final isCustomScheme = uri.scheme == 'wakamap' &&
        uri.host.toLowerCase() == 'connect' &&
        uri.pathSegments.isNotEmpty;

    if (!isWebLink && !isCustomScheme) {
      return null;
    }

    final code =
        (isWebLink ? uri.pathSegments[1] : uri.pathSegments.first).trim();
    if (code.isEmpty || code.length > 255) {
      return null;
    }

    return code;
  }

  void _schedulePendingLinkProcessing() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(processPendingLink());
    });
  }

  Future<void> processPendingLink() async {
    if (_pendingPlaceCode.isEmpty || _isProcessing) {
      return;
    }
    if (!Get.isRegistered<AppLocalStorageService>()) {
      return;
    }
    if (Get.currentRoute == AppRoutes.splash ||
        Get.currentRoute == AppRoutes.intro) {
      return;
    }

    final localStorage = Get.find<AppLocalStorageService>();
    if (localStorage.isNotLoggedIn()) {
      if (Get.currentRoute != AppRoutes.login) {
        AppHelper.goToLoginScreenWithMessage(
          message: 'Please log in to open this shared place.',
        );
      }
      return;
    }

    _isProcessing = true;
    final placeCode = _pendingPlaceCode;
    final response = await APIRepo.decodePlaceCode(
      requestBody: {'placeCode': placeCode},
    );
    _isProcessing = false;

    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(apiResponse: response);
      if (shouldRetry) {
        await processPendingLink();
      }
      return;
    }
    if (response!.data.isEmpty) {
      _pendingPlaceCode = '';
      APIHelper.onFailure('Place code not found');
      return;
    }

    _pendingPlaceCode = '';
    AppHelper.showSnackBar('Shared place opened successfully.');
    Get.toNamed(AppRoutes.connectMap, arguments: response.data);
  }

  Future<void> dispose() async {
    await _linkSubscription?.cancel();
    _linkSubscription = null;
  }
}
