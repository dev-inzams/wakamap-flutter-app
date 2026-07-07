import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/models/enums/otp_verification_type.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/forget_password/forget_password_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';
import 'package:waka/ui/widgets/screen_widgets/others_screen_widgets.dart';
import 'package:waka/utils/app_singleton.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgetPasswordScreenController>(
      init: ForgetPasswordScreenController(),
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
                    'Forget password',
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
                  key: controller.forgetPasswordFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      switch (AppSingleton
                          .instance.settingsDetails.otpVerificationTypeAsEnum) {
                        OtpVerificationType.email => TextFormFieldWidget(
                            labelText: 'Email',
                            hintText: 'example@gmail.com',
                            controller: controller.emailController,
                            validator: controller.emailValidator,
                            suffixIcon: SizedBox.square(
                              dimension: 24,
                              child: Image.asset(AppAssetImage.emailImage),
                            ),
                          ),
                        OtpVerificationType.phone => PhoneTextFormFieldWidget(
                            labelText: 'Phone number',
                            hintText: '********',
                            controller: controller.phoneController,
                            validator: controller.phoneValidator,
                            suffixIcon: SizedBox.square(
                              dimension: 24,
                              child: Image.asset(AppAssetImage.phoneImage),
                            ),
                            initialCountryCode: controller.selectedCountryCode,
                            onCountryCodeChanged:
                                controller.onCountryCodeChange,
                          ),
                        _ => SizedBox.shrink()
                      },
                    ],
                  ),
                ),
                const VerticalGap(30),
                Center(
                  child: ButtonWidget(
                    onTap: controller.onRequestOtpButtonTap,
                    padding: const EdgeInsets.symmetric(horizontal: 60),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Request OTP'),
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
                const VerticalGap(35),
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
