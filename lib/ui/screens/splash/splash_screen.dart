import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/splash/splash_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashScreenController>(
      init: SplashScreenController(),
      builder: (controller) => Scaffold(
        body: SidePaddedWidget(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                AppAssetImage.splashLogoImage,
                fit: BoxFit.fitWidth,
              ),
              const VerticalGap(75),
              SizedBox(
                width: context.width * 0.7,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: const LinearProgressIndicator(minHeight: 20),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: const ScaffoldBottomWidget(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'v1.0.0',
                style: TextStyle(color: AppColor.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
