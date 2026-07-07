import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/set_new_password/set_new_password_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';
import 'package:waka/ui/widgets/screen_widgets/others_screen_widgets.dart';
import 'package:waka/utils/extensions/text_editing_controller.dart';

class SetNewPasswordScreen extends StatelessWidget {
  const SetNewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SetNewPasswordScreenController>(
      init: SetNewPasswordScreenController(),
      global: false,
      builder: (controller) => Scaffold(
        body: SidePaddedWidget(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                VerticalGap(context.mediaQueryViewPadding.top),
                const ScreenTopGap(),
                const VerticalGap(42),
                SizedBox(
                  height: 256,
                  child: Image.asset(
                    AppAssetImage.authIllustrationImage,
                    fit: BoxFit.fitWidth,
                  ),
                ),
                const VerticalGap(35),
                const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    'Set new password',
                    style: TextStyle(
                      fontSize: 25,
                      color: AppColor.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const DividerWidget(),
                const VerticalGap(35),
                Form(
                  key: controller.setNewPasswordFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const VerticalGap(25),
                      TextFormFieldWidget(
                        labelText: 'Password',
                        hintText: '********',
                        validator: controller.passwordValidator,
                        controller: controller.passwordController,
                        isPasswordTextField: controller.hidePassword,
                        suffixSpaceSize: 2,
                        suffixIcon: TightIconButtonWidget(
                          padding: const EdgeInsets.all(4),
                          onTap: controller.onTogglePasswordButtonTap,
                          icon: Icon(
                            controller.hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                      const VerticalGap(25),
                      TextFormFieldWidget(
                        labelText: 'Confirm password',
                        hintText: '********',
                        validator: controller.confirmPasswordValidator,
                        controller: controller.confirmPasswordController,
                        isPasswordTextField: controller.hideConfirmPassword,
                        suffixSpaceSize: 2,
                        suffixIcon: TightIconButtonWidget(
                          padding: const EdgeInsets.all(4),
                          onTap: controller.onToggleConfirmPasswordButtonTap,
                          icon: Icon(
                            controller.hideConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const VerticalGap(30),
                Center(
                  child: ButtonWidget(
                    onTap: (controller.passwordController.trimmedText.isEmpty &&
                            controller
                                .confirmPasswordController.trimmedText.isEmpty)
                        ? null
                        : controller.onSetNewPasswordButtonTap,
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Set new password'),
                        HorizontalGap(5),
                        controller.isLoading
                            ? SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : Icon(
                                Icons.chevron_right,
                                size: 24,
                              ),
                      ],
                    ),
                  ),
                ),
                const ScreenBottomGap(),
                VerticalGap(context.mediaQueryViewPadding.bottom),
              ],
            ),
          ),
        ),
        bottomNavigationBar: const BottomCompassWidget(),
      ),
    );
  }
}
