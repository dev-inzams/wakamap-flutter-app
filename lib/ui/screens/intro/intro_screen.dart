import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/screens/intro/intro_screen_controller.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IntroScreenController>(
      init: IntroScreenController(),
      builder: (controller) => Scaffold(
        body: SidePaddedWidget(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const VerticalGap(42),
                SizedBox.square(
                  dimension: 52,
                  child: Image.asset(AppAssetImage.logoImage),
                ),
                const Text(
                  'Welcome to waka - show ya way!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColor.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const VerticalGap(15),
                SizedBox(
                  height: 256,
                  child: Image.asset(
                    AppAssetImage.introIllustrationImage,
                    fit: BoxFit.fitWidth,
                  ),
                ),
                const VerticalGap(35),
                Text(
                  'Enjoy waka well-well wit Waka, di GPS navigation wey dem make just for you.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const VerticalGap(45),
                ButtonWidget(
                  onTap: controller.onLetsGetGoingButtonTap,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Let\'s get going'),
                      HorizontalGap(5),
                      Icon(
                        Icons.chevron_right,
                        size: 24,
                      ),
                    ],
                  ),
                ),
                const ScreenBottomGap(),
              ],
            ),
          ),
        ),
        bottomNavigationBar: ScaffoldBottomWidget(
          backgroundColor: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox.square(
                dimension: 53,
                child: Image.asset(AppAssetImage.compassImage),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
