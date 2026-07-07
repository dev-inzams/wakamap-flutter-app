import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/otp/otp_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/screen_widgets/others_screen_widgets.dart';
import 'package:waka/utils/extensions/duration.dart';

class OTPScreen extends StatelessWidget {
  const OTPScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OTPScreenController>(
      init: OTPScreenController(),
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
                const Text(
                  'OTP verification',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColor.label,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const VerticalGap(16),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'We sent you a one time password on this ',
                      ),
                      TextSpan(
                        text: controller.isIdentifierPhone
                            ? 'phone number'
                            : 'email address',
                      ),
                    ],
                    style: TextStyle(color: AppColor.primary),
                  ),
                  textAlign: TextAlign.center,
                ),
                const VerticalGap(5),
                Text(
                  controller.identifier,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColor.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const VerticalGap(15),
                Pinput(
                  length: 6,
                  controller: controller.otpController,
                  followingPinTheme: PinTheme(
                    constraints: BoxConstraints(minWidth: 40, minHeight: 40),
                    decoration: BoxDecoration(
                      color: Color(0xFFE1E1E1),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColor.textFieldBorder),
                    ),
                  ),
                  defaultPinTheme: PinTheme(
                    constraints: BoxConstraints(minWidth: 40, minHeight: 40),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColor.button),
                    ),
                  ),
                ),
                const VerticalGap(35),
                Text(
                  '${controller.remainingDuration.toHumanReadableMinutesText}:${controller.remainingDuration.toHumanReadableSecondsText}',
                  style: TextStyle(color: AppColor.hintText),
                ),
                const VerticalGap(13),
                if (controller.isWaitingDone)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'No OTP sent yet?',
                        style: TextStyle(color: AppColor.hintText),
                      ),
                      const HorizontalGap(5),
                      TightTextButtonWidget(
                        onTap: controller.onResentOTPButtonTap,
                        child: Text('Resent OTP'),
                      ),
                    ],
                  ),
                const VerticalGap(15),
                Center(
                  child: ButtonWidget(
                    onTap: controller.otpController.text.length != 6
                        ? null
                        : controller.onSubmitButtonTap,
                    padding: const EdgeInsets.symmetric(horizontal: 80),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Submit'),
                        if (controller.isLoading) const HorizontalGap(5),
                        if (controller.isLoading)
                          SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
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
