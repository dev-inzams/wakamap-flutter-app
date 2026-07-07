import 'dart:async';
import 'dart:developer';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:waka/models/api_responses/core_api_responses/paginated_data_response.dart';
import 'package:waka/models/api_responses/notification_details.dart';
import 'package:waka/services/notification_service.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

class NotificationScreenController extends GetxController {
  PagingController<int, AppNotificationDetails> notificationsPagingController =
      PagingController(firstPageKey: 1);
  StreamSubscription<NotificationResponse>? notificationResponseListener;

  void onNotificationTap(AppNotificationDetails notification) {
    notification.isRead = true;
    update();
    _readNotification(notificationID: notification.id);
  }

  Future<void> _getNotifications({required int currenPageIndex}) async {
    final response = await APIRepo.getNotifications(
      queries: {
        'page': currenPageIndex.toString(),
      },
    );
    log(APIHelper.getUserBearerToken());
    if (response?.error ?? true) {
      final shouldRetry =
          await APIHelper.onError(apiResponse: response, showError: false);
      if (shouldRetry) {
        _getNotifications(currenPageIndex: currenPageIndex);
        return;
      }
      notificationsPagingController.error =
          response?.errorMessage ?? AppUIConstants.somethingWentWrongMessage;
      return;
    }
    _onSuccessGetNearbyServices(response!.data);
  }

  void _onSuccessGetNearbyServices(
    PaginatedDataResponse<AppNotificationDetails> responseData,
  ) {
    final isLastPage = !responseData.hasNextPage;

    if (isLastPage) {
      notificationsPagingController.appendLastPage(responseData.docs);
      return;
    }
    final nextPageNumber = responseData.page + 1;
    notificationsPagingController.appendPage(
      responseData.docs,
      nextPageNumber,
    );
  }

  Future<void> _readNotification({required String notificationID}) async {
    final response = await APIRepo.readNotification(
      body: {
        '_id': notificationID,
      },
    );
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        _readNotification(notificationID: notificationID);
      }
      return;
    }
    AppHelper.showSnackBar(response!.message);
    notificationsPagingController.refresh();
    update();
  }

  void _attachListeners() {
    if (notificationResponseListener == null) {
      notificationResponseListener =
          AppNotificationService.notificationResponse.listen(
        (p0) {},
      );
      notificationResponseListener?.onData(
        (data) {
          notificationsPagingController.refresh();
        },
      );
    }
  }

  Future<void> _disposeListeners() async {
    await notificationResponseListener?.cancel();
    notificationResponseListener = null;
  }

  @override
  void onInit() {
    notificationsPagingController.addPageRequestListener(
      (pageKey) => _getNotifications(currenPageIndex: pageKey),
    );
    _attachListeners();
    super.onInit();
  }

  @override
  void onClose() {
    notificationsPagingController.dispose();
    _disposeListeners();
    super.onClose();
  }

  static NotificationScreenController? get instance {
    try {
      return Get.find<NotificationScreenController>();
    } catch (e) {
      return null;
    }
  }
}
