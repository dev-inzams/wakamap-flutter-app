import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/bottomsheets/profile_update/social_links/profile_update_social_links_bottom_sheet_controller.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';

class ProfileUpdateSocialLinksBottomSheet extends StatelessWidget {
  const ProfileUpdateSocialLinksBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileUpdateSocialLinksBottomSheetController>(
      init: ProfileUpdateSocialLinksBottomSheetController(),
      builder: (controller) => SidePaddedWidget(
        padding: 24,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            VerticalGap(16),
            Center(
              child: Container(
                height: 4,
                width: 70,
                decoration: ShapeDecoration(
                  shape: StadiumBorder(),
                  color: AppColor.divider,
                ),
              ),
            ),
            VerticalGap(16),
            TextFormFieldWidget(
              labelText: controller.textFieldLabel,
              hintText: controller.textFieldHint,
              controller: controller.textController,
            ),
            const VerticalGap(30),
            Center(
              child: ButtonWidget(
                onTap: controller.onUpdateButtonTap,
                padding: const EdgeInsets.symmetric(horizontal: 80),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Update profile'),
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
            ),
            ScreenBottomGap(),
          ],
        ),
      ),
    );
  }
}
