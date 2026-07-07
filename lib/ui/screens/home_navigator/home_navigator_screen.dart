import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/home_navigator/booth/booth_screen.dart';
import 'package:waka/ui/screens/home_navigator/home/home_screen.dart';
import 'package:waka/ui/screens/home_navigator/home_navigator_screen_controller.dart';
import 'package:waka/ui/screens/home_navigator/results/results_screen.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/image.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/screen_widgets/home_navigator_screen_widgets.dart';
import 'package:waka/utils/constants/routes.dart';

class HomeNavigatorScreen extends StatelessWidget {
  const HomeNavigatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeNavigatorScreenController>(
      init: HomeNavigatorScreenController(),
      global: true,
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.titleText),
          actions: [
            RawButtonWidget(
              borderRadiusValue: 10,
              onTap: controller.onNotificationIconTap,
              child: const SizedBox.square(
                dimension: 34,
                child: Center(
                  child: Icon(
                    Icons.notifications_none_rounded,
                    size: 24,
                    color: AppColor.grayText,
                  ),
                ),
              ),
            ),
            const HorizontalGap(6),
            RawButtonWidget(
              isCircleShape: true,
              onTap: controller.onProfilePictureTap,
              child: SizedBox.square(
                dimension: 40,
                child: controller.profile.isEmpty
                    ? Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.primary, width: 2),
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image:
                                Image.asset(AppAssetImage.profileImage).image,
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                    : MixedImageWidget(
                        imageData: controller.profile.image,
                        cacheHeight: 160,
                        cacheWidth: 160,
                        placeholderImageAssetLocation:
                            AppAssetImage.profileImage,
                        imageBuilder: (context, imageProvider) => Container(
                          decoration: BoxDecoration(
                            border:
                                Border.all(color: AppColor.primary, width: 2),
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: imageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
            const HorizontalGap(12),
          ],
        ),
        drawer: Drawer(
          backgroundColor: AppColor.lightGreen,
          child: SidePaddedWidget(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                VerticalGap(context.mediaQueryViewPadding.top),
                ScreenTopGap(),
                SizedBox.square(
                  dimension: 52,
                  child: Image.asset(AppAssetImage.logoImage),
                ),
                const Text(
                  'Welcome to waka Menu show ya way!',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColor.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const VerticalGap(10),
                const DividerWidget(),
                const VerticalGap(25),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        DrawerButtonWidget(
                          onTap: controller.onProfilePictureTap,
                          icon: Image.asset(
                            AppAssetImage.profileImage,
                            color: AppColor.primary,
                          ),
                          label: 'Profile',
                        ),
                        const DividerWidget(),
/*                         const VerticalGap(5),
                        DrawerButtonWidget(
                          onTap: () {
                            Get.toNamed(AppRoutes.subscriptionList);
                          },
                          icon: Image.asset(
                            AppAssetImage.profileImage,
                            color: AppColor.primary,
                          ),
                          label: 'Subscription',
                        ), 
                        const DividerWidget(), */
                        const VerticalGap(5),
                        DrawerButtonWidget(
                          onTap: controller.onPlaceCodeBottomNavbarButtonTap,
                          icon: Image.asset(
                            AppAssetImage.locationImage,
                            color: AppColor.primary,
                          ),
                          label: 'Place Code',
                        ),
                        const DividerWidget(),
                        const VerticalGap(5),
                        DrawerButtonWidget(
                          onTap: controller.onConnectWithFriendsTap,
                          icon: const Icon(
                            Icons.people_alt_outlined,
                            color: AppColor.primary,
                          ),
                          label: 'Connect',
                        ),
                        const DividerWidget(),
                        const VerticalGap(5),
                        DrawerButtonWidget(
                          onTap: () {
                            Get.toNamed(AppRoutes.settings);
                          },
                          icon: Image.asset(
                            AppAssetImage.settingsImage,
                            color: AppColor.primary,
                          ),
                          label: 'Settings',
                        ),
                        const DividerWidget(),
                      ],
                    ),
                  ),
                ),
                ScreenBottomGap(),
                VerticalGap(context.mediaQueryViewPadding.bottom),
              ],
            ),
          ),
        ),
        body: IndexedStack(
          index: controller.currentIndex,
          children: [
            HomeScreen(),
            controller.isPageLoaded(1) ? BoothScreen() : const SizedBox(),
            controller.isPageLoaded(2) ? ResultsScreen() : const SizedBox(),
          ],
        ),
        bottomNavigationBar: SidePaddedWidget(
          padding: 5,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: BottomNavButtonWidget(
                      onTap: controller.onHomeBottomNavbarButtonTap,
                      icon: SizedBox.square(
                        dimension: 24,
                        child: SvgPictureAssetWidget(
                          AppAssetImage.homeSVG,
                          color: AppColor.grayText,
                        ),
                      ),
                      selectedIcon: SizedBox.square(
                        dimension: 24,
                        child: SvgPictureAssetWidget(
                          AppAssetImage.homeSVG,
                          color: AppColor.selectedState,
                        ),
                      ),
                      label: 'Home',
                      isSelected: controller.currentIndex == 0,
                    ),
                  ),
                  Expanded(
                    child: BottomNavButtonWidget(
                      onTap: controller.onResultsBottomNavbarButtonTap,
                      icon: SizedBox.square(
                        dimension: 24,
                        child: Icon(
                          Icons.bar_chart_outlined,
                          color: AppColor.grayText,
                        ),
                      ),
                      selectedIcon: SizedBox.square(
                        dimension: 24,
                        child: Icon(
                          Icons.bar_chart_rounded,
                          color: AppColor.selectedState,
                        ),
                      ),
                      label: 'Results',
                      isSelected: controller.currentIndex == 2,
                    ),
                  ),
                  BottomNavButtonWidget(
                    onTap: controller.onCenterLocationBottomNavbarButtonTap,
                    icon: Container(
                      height: 63,
                      width: 63,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF142E15).withValues(
                          alpha: 0.35,
                        ), /* Color.alphaBlend(Color(0xFF142E15),
                                Colors.white.withValues(alpha: 0.35)) */
                      ),
                      child: SizedBox.square(
                        dimension: 35,
                        child: Image.asset(AppAssetImage.compassIconImage),
                      ),
                    ),
                    selectedIcon: Container(
                      height: 63,
                      width: 63,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF00BA07).withValues(
                          alpha: 0.35,
                        ), /* Color.alphaBlend(Color(0xFF00BA07),
                                Colors.white.withValues(alpha: 0.35)) */
                      ),
                      child: SizedBox.square(
                        dimension: 35,
                        child: Image.asset(AppAssetImage.compassIconImage),
                      ),
                    ),
                    showOnlyIcon: true,
                    isSelected: controller.isCenterNavTabActive,
                  ),
                  Expanded(
                    child: BottomNavButtonWidget(
                      onTap: controller.onPlaceCodeBottomNavbarButtonTap,
                      icon: SizedBox.square(
                        dimension: 24,
                        child: Image.asset(AppAssetImage.placeCodeImage),
                      ),
                      selectedIcon: SizedBox.square(
                        dimension: 24,
                        child: Image.asset(
                          AppAssetImage.placeCodeSelectedImage,
                        ),
                      ),
                      label: 'Place code',
                      isSelected: controller.currentIndex == 3,
                    ),
                  ),
                  Expanded(
                    child: BottomNavButtonWidget(
                      onTap: controller.onBoothBottomNavbarButtonTap,
                      icon: SizedBox.square(
                        dimension: 24,
                        child: Icon(
                          Icons.how_to_vote_outlined,
                          color: AppColor.grayText,
                        ),
                      ),
                      selectedIcon: SizedBox.square(
                        dimension: 24,
                        child: Icon(
                          Icons.how_to_vote_rounded,
                          color: AppColor.selectedState,
                        ),
                      ),
                      label: 'Booth',
                      isSelected: controller.currentIndex == 1,
                    ),
                  ),
                ],
              ),
              VerticalGap(10),
              VerticalGap(context.mediaQueryViewPadding.bottom),
            ],
          ),
        ),
      ),
    );
  }
}
