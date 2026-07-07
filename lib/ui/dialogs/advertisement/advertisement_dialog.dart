import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/dialogs/advertisement/advertisement_dialog_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/dialogs.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/extensions/list_of_string.dart';

class AdvertisementDialog extends StatelessWidget {
  const AdvertisementDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdvertisementDialogController>(
      init: AdvertisementDialogController(),
      global: false,
      builder: (controller) => PopScope(
        canPop: false,
        child: AlertDialogWidget(
          contentWidget: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              VerticalGap(12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      controller.advertiseDetails.businessProfile.name,
                      style: TextStyle(
                        color: AppColor.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: controller.onCloseButtonTap,
                    icon: Icon(Icons.close),
                  ),
                ],
              ),
              VerticalGap(12),
              SizedBox(
                height: 176,
                child: RawButtonWidget(
                  onTap: () {
                    Get.toNamed(
                      AppRoutes.imageZoom,
                      arguments:
                          controller.advertiseDetails.bannerImages.safeFirst(),
                    );
                  },
                  child: CachedNetworkImageWidget(
                    imageURL:
                        controller.advertiseDetails.bannerImages.safeFirst(),
                    cacheHeight: 528,
                    cacheWidth: 1080,
                  ),
                ),
              ),
              Row(
                children: [
                  Text(
                    controller.advertiseDetails.couponCode,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColor.primary,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: controller.onCopyButtonTap,
                    icon: Icon(Icons.copy),
                  ),
                ],
              ),
              DividerWidget(color: AppColor.primary),
              VerticalGap(5),
              Center(
                child: Text(
                  'Coupon code',
                  style: TextStyle(fontSize: 10),
                ),
              ),
              VerticalGap(12),
            ],
          ),
        ),
      ),
    );
  }
}
