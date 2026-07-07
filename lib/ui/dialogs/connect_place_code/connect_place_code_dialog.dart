import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/dialogs/connect_place_code/connect_place_code_dialog_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/dialogs.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';

class ConnectPlaceCodeDialog extends StatelessWidget {
  const ConnectPlaceCodeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ConnectPlaceCodeDialogController>(
      init: ConnectPlaceCodeDialogController(),
      global: false,
      builder: (controller) => AlertDialogWidget(
        contentWidget: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            VerticalGap(24),
            Text(
              'Connect',
              style: TextStyle(
                color: AppColor.button,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const VerticalGap(24),
            TextFormFieldWidget(
              controller: controller.codeController,
              labelText: 'Place Code',
              hintText: 'ChIJNZvamGSb_zkRDaKMc4AdiBM',
              suffixIcon: SizedBox.square(
                dimension: 24,
                child: Image.asset(AppAssetImage.placeCodeImage),
              ),
            ),
            const VerticalGap(15),
            ButtonWidget(
              onTap: controller.onConnectButtonTap,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Connect'),
                  HorizontalGap(8),
                  controller.isLoading
                      ? SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : SizedBox.shrink(),
                ],
              ),
            ),
            VerticalGap(12),
          ],
        ),
      ),
    );
  }
}
