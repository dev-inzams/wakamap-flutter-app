import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/bottomsheets/place_code/place_code_bottomsheet_controller.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';
import 'package:waka/utils/extensions/text_editing_controller.dart';
import 'package:waka/utils/helpers/helper.dart';

class PlaceCodeBottomsheet extends StatelessWidget {
  const PlaceCodeBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PlaceCodeBottomsheetController>(
      global: false,
      init: PlaceCodeBottomsheetController(),
      builder: (controller) => Builder(
        builder: (context) {
          return SidePaddedWidget(
            padding: 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                VerticalGap(24),
                Text(
                  'Place Code',
                  style: TextStyle(
                    color: AppColor.button,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const VerticalGap(24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextFormFieldWidget(
                        controller: controller.addressController,
                        labelText: 'Ya place',
                        isReadOnly: true,
                        hintText: 'Benin city',
                        suffixIcon: SizedBox.square(
                          dimension: 24,
                          child: Image.asset(AppAssetImage.placeCodeImage),
                        ),
                      ),
                    ),
                    const HorizontalGap(8),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 7),
                      child: FloatingActionButton.small(
                        onPressed: controller.refreshCurrentLocation,
                        child: controller.isLocationLoading
                            ? SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(),
                              )
                            : Icon(Icons.my_location_outlined),
                      ),
                    ),
                  ],
                ),
                const VerticalGap(15),
                ButtonWidget(
                  onTap: controller.shouldDisableGenerateCodeButton
                      ? null
                      : controller.onGenerateCodeButtonTap,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Generate place code'),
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
                const VerticalGap(15),
                TextFormFieldWidget(
                  controller: controller.codeController,
                  labelText: 'Place Code',
                  hintText: 'ChIJNZvamGSb_zkRDaKMc4AdiBM',
                  isReadOnly: true,
                  suffixIcon: TightIconButtonWidget(
                    onTap: controller.shouldDisableCopyPlaceCode
                        ? null
                        : () async {
                            await AppHelper.copyToClipboard(
                              controller.codeController.trimmedText,
                            );
                            AppHelper.showToast(
                              'Place code copied to clipboard',
                            );
                          },
                    icon: SizedBox.square(
                      dimension: 24,
                      child: Icon(
                        Icons.copy_outlined,
                        color: controller.shouldDisableCopyPlaceCode
                            ? AppColor.divider
                            : AppColor.primary,
                      ),
                    ),
                  ),
                ),
                const VerticalGap(15),
                TextFormFieldWidget(
                  controller: controller.shareLinkController,
                  labelText: 'Share link',
                  hintText: 'https://wakamap.com/connect/...',
                  isReadOnly: true,
                  suffixIcon: TightIconButtonWidget(
                    onTap: controller.shouldDisableSharePlaceCode
                        ? null
                        : controller.onCopyShareLinkButtonTap,
                    icon: Icon(
                      Icons.link_rounded,
                      color: controller.shouldDisableSharePlaceCode
                          ? AppColor.divider
                          : AppColor.primary,
                    ),
                  ),
                ),
                const VerticalGap(15),
                Row(
                  children: [
                    Expanded(
                      child: ButtonWidget(
                        onTap: controller.shouldDisableSharePlaceCode
                            ? null
                            : controller.onCopyShareLinkButtonTap,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.copy_rounded, size: 18),
                            HorizontalGap(7),
                            Text('Copy link'),
                          ],
                        ),
                      ),
                    ),
                    const HorizontalGap(10),
                    Expanded(
                      child: ButtonWidget(
                        onTap: controller.shouldDisableSharePlaceCode
                            ? null
                            : () => controller.onShareLinkButtonTap(context),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.share_rounded, size: 18),
                            HorizontalGap(7),
                            Text('Share link'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const VerticalGap(24),
                ScreenBottomGap(),
              ],
            ),
          );
        },
      ),
    );
  }
}
