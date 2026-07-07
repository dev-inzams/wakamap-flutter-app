import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/login/login_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';
import 'package:waka/ui/widgets/screen_widgets/others_screen_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginScreenController>(
      init: LoginScreenController(),
      global: false,
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Login'),
        ),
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
                    'Log in',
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
                  key: controller.loginFormKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormFieldWidget(
                        labelText: 'Email',
                        hintText: 'example@gmail.com',
                        controller: controller.emailPhoneController,
                        validator: controller.emailValidator,
                        suffixIcon: SizedBox.square(
                          dimension: 24,
                          child: Image.asset(AppAssetImage.emailImage),
                        ),
                      ),
                      const VerticalGap(25),
                      //password
                      TextFormFieldWidget(
                        labelText: 'Password',
                        hintText: '********',
                        controller: controller.passwordController,
                        validator: controller.passwordValidator,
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
                    ],
                  ),
                ),
                const VerticalGap(12),
                // const VerticalGap(25),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TightTextButtonWidget(
                    onTap: controller.onForgetPasswordTap,
                    child: const Text('Forgot password?'),
                  ),
                ),
                const VerticalGap(35),
                Center(
                  child: ButtonWidget(
                    onTap: controller.onLoginButtonTap,
                    padding: const EdgeInsets.symmetric(horizontal: 80),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Log in'),
                        HorizontalGap(8),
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
/*                 Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Or continue with',
                      style: TextStyle(
                        color: AppColor.grayText,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const VerticalGap(20),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        RawButtonWidget(
                          onTap: controller.onFacebookButtonTap,
                          isCircleShape: true,
                          child: SizedBox.square(
                            dimension: 45,
                            child: SvgPicture.asset(
                              AppAssetImage.facebookSVG,
                            ),
                          ),
                        ),
                        const HorizontalGap(35),
                        RawButtonWidget(
                          onTap: controller.onGoogleButtonTap,
                          isCircleShape: true,
                          child: SizedBox.square(
                            dimension: 45,
                            child: SvgPicture.asset(AppAssetImage.googleSVG),
                          ),
                        ),
                      ],
                    ),
                  ],
                ), */
                // const VerticalGap(55),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.center,
                  children: [
                    Text('Don\'t have an account?'),
                    const HorizontalGap(10),
                    TightTextButtonWidget(
                      onTap: controller.onRegisterNowButtonTap,
                      child: Text('Register now'),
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
