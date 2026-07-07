import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/bottomsheets/profile_update/text_field/profile_update_text_field_bottom_sheet_controller.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';

class ProfileUpdateTextFieldBottomSheet extends StatelessWidget {
  const ProfileUpdateTextFieldBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileUpdateTextFieldBottomSheetController>(
      init: ProfileUpdateTextFieldBottomSheetController(),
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
