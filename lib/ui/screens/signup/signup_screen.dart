import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/signup/signup_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';
import 'package:waka/ui/widgets/screen_widgets/others_screen_widgets.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupScreenController>(
      init: SignupScreenController(),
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
                    'Sign up',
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
                  key: controller.signupFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormFieldWidget(
                        labelText: 'Name',
                        hintText: 'John Doe',
                        controller: controller.nameController,
                        validator: controller.nameValidator,
                        suffixIcon: SizedBox.square(
                          dimension: 24,
                          child: Image.asset(AppAssetImage.profileImage),
                        ),
                      ),
                      const VerticalGap(25),
                      TextFormFieldWidget(
                        labelText: 'Email',
                        hintText: 'example@gmail.com',
                        controller: controller.emailController,
                        validator: controller.emailValidator,
                        suffixIcon: SizedBox.square(
                          dimension: 24,
                          child: Image.asset(AppAssetImage.emailImage),
                        ),
                      ),
                      const VerticalGap(25),
                      PhoneTextFormFieldWidget(
                        labelText: 'Phone number',
                        hintText: '********',
                        controller: controller.phoneController,
                        validator: controller.phoneValidator,
                        suffixIcon: SizedBox.square(
                          dimension: 24,
                          child: Image.asset(AppAssetImage.phoneImage),
                        ),
                        initialCountryCode: controller.selectedCountryCode,
                        onCountryCodeChanged: controller.onCountryCodeChange,
                      ),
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
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CheckboxWidget(
                      value: controller.isCheckboxSelected,
                      onChanged: controller.onCheckBoxChanged,
                    ),
                    const HorizontalGap(10),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'By signing up, you are agreed to the ',
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  controller.onCheckBoxChanged(
                                    !controller.isCheckboxSelected,
                                  );
                                },
                            ),
                            TextSpan(
                              text: 'terms and conditions',
                              style: const TextStyle(color: AppColor.button),
                              recognizer: TapGestureRecognizer()..onTap = () {},
                            ),
                            const TextSpan(text: ' & '),
                            TextSpan(
                              text: 'privacy policy',
                              style: const TextStyle(color: AppColor.button),
                              recognizer: TapGestureRecognizer()..onTap = () {},
                            ),
                          ],
                        ),
                        style: const TextStyle(color: AppColor.grayText),
                      ),
                    ),
                  ],
                ),
                const VerticalGap(35),
                Center(
                  child: ButtonWidget(
                    onTap: controller.isCheckboxSelected
                        ? controller.onSignupButtonTap
                        : null,
                    padding: const EdgeInsets.symmetric(horizontal: 80),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Sign up'),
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
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.center,
                  children: [
                    const Text('Joined us before?'),
                    const HorizontalGap(10),
                    TightTextButtonWidget(
                      onTap: controller.onLoginButtonTap,
                      child: const Text('Login'),
                    ),
                  ],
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
