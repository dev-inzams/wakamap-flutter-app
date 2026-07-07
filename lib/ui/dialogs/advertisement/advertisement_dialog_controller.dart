import 'package:get/get.dart';
import 'package:waka/models/api_responses/advertise_details/advertise_details.dart';
import 'package:waka/utils/helpers/helper.dart';

class AdvertisementDialogController extends GetxController {
  AdvertiseDetails advertiseDetails = AdvertiseDetails.empty();
  // Timer timer = Timer(const Duration(seconds: 1), () {});
  void onCloseButtonTap() {
    // _cancelTimer();
    Get.back();
  }

  void onCopyButtonTap() async {
    await AppHelper.copyToClipboard(advertiseDetails.couponCode);
    AppHelper.showSnackBar('Coupon code copied to clipboard');
  }

/*   void _cancelTimer() {
    if (timer.isActive) {
      timer.cancel();
    }
  } */

  void _getDialogParameter() {
    final arguement = Get.arguments;
    if (arguement is AdvertiseDetails) {
      advertiseDetails = arguement;
    }
  }

  @override
  void onInit() {
    _getDialogParameter();
/*     timer = Timer(const Duration(seconds: 15), () {
      _cancelTimer();
      if (Get.isDialogOpen == true) {
        Get.back(result: true);
      }
    }); */
    super.onInit();
  }

  @override
  void onClose() {
    // _cancelTimer();
    super.onClose();
  }
}
