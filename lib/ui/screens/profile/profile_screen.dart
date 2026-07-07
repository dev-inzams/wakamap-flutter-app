import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:waka/models/enums/gender.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/profile/profile_screen_controller.dart';
import 'package:waka/ui/screens/profile/profile_screen_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/image.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileScreenController>(
      init: ProfileScreenController(),
      global: true,
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Your profile'),
        ),
        body: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              const ScreenTopGap(),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: ShapeDecoration(
                      shape: CircleBorder(),
                      color: AppColor.primary.withValues(alpha: 0.1),
                    ),
                  ),
                  Container(
                    height: 80,
                    width: 80,
                    decoration: ShapeDecoration(
                      shape: CircleBorder(),
                      color: AppColor.primary.withValues(alpha: 0.3),
                    ),
                  ),
                  Stack(
                    alignment: AlignmentDirectional.bottomEnd,
                    children: [
                      SizedBox.square(
                        dimension: 64,
                        child: controller.isUploading
                            ? Center(
                                child: CircularProgressIndicator(),
                              )
                            : controller.profile.isEmpty
                                ? Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: AppColor.primary,
                                        width: 2,
                                      ),
                                      shape: BoxShape.circle,
                                      image: DecorationImage(
                                        image: Image.asset(
                                          AppAssetImage.profileImage,
                                        ).image,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  )
                                : MixedImageWidget(
                                    imageData: controller.profilePictureData,
                                    cacheHeight: 256,
                                    cacheWidth: 256,
                                    placeholderImageAssetLocation:
                                        AppAssetImage.profileImage,
                                    imageBuilder: (context, imageProvider) =>
                                        Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: AppColor.primary,
                                          width: 2,
                                        ),
                                        shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: imageProvider,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ),
                      ),
                      SizedBox.square(
                        dimension: 16,
                        child: TightIconButtonWidget(
                          onTap: controller.onProfileCameraButtonTap,
                          icon: Image.asset(AppAssetImage.cameraImage),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const VerticalGap(5),
              Text(
                controller.profile.name,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              const VerticalGap(2),
              Text(
                controller.profile.email,
                style: TextStyle(fontSize: 12, color: Colors.black),
              ),
              const VerticalGap(5),
              TabBar(
                tabs: [
                  Tab(
                    text: 'General',
                  ),
                  Tab(
                    text: 'Address',
                  ),
                  Tab(
                    text: 'Social',
                  ),
                ],
              ),
              const VerticalGap(5),
              Expanded(
                child: TabBarView(
                  children: [
                    // General tab content
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onNameProfileButtonTap,
                            icon: Image.asset(AppAssetImage.profileImage),
                            label: 'Name',
                            value: controller.profile.name,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onEmailButtonTap,
                            icon: Image.asset(AppAssetImage.emailImage),
                            label: 'Email',
                            value: controller.profile.email,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onPhoneButtonTap,
                            icon: Image.asset(AppAssetImage.phoneImage),
                            label: 'Phone',
                            value: controller.profile.phone,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onGenderProfileButtonTap,
                            icon: Image.asset(AppAssetImage.profileImage),
                            label: 'Gender',
                            value: controller.profile.genderAsEnum ==
                                    Gender.unknown
                                ? 'Not set'
                                : controller.profile.genderAsEnum.viewableText,
                          ),
                          const ScreenBottomGap(),
                        ],
                      ),
                    ),

                    // Address tab content
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onAddressCityButtonTap,
                            icon: Image.asset(AppAssetImage.placeCodeImage),
                            label: 'City',
                            value: controller.profile.address.city,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onAddressCountryButtonTap,
                            icon: Image.asset(AppAssetImage.placeCodeImage),
                            label: 'Country',
                            value: controller.profile.address.country,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onAddressPresentButtonTap,
                            icon: Image.asset(AppAssetImage.placeCodeImage),
                            label: 'Present address',
                            value: controller.profile.address.present,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onAddressPermanentButtonTap,
                            icon: Image.asset(AppAssetImage.placeCodeImage),
                            label: 'Permanent address',
                            value: controller.profile.address.permanent,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onAddressStateButtonTap,
                            icon: Image.asset(AppAssetImage.placeCodeImage),
                            label: 'State',
                            value: controller.profile.address.state,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onAddressZipCodeButtonTap,
                            icon: Image.asset(AppAssetImage.placeCodeImage),
                            label: 'Zip code',
                            value: controller.profile.address.zipCode,
                          ),
                          const ScreenBottomGap(),
                        ],
                      ),
                    ),
                    // Social tab content
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onSocialFacebookButtonTap,
                            icon: SvgPicture.asset(AppAssetImage.facebookSVG),
                            label: 'Facebook',
                            value: controller.profile.socialLinks.facebook,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onSocialTwitterButtonTap,
                            icon: Image.asset(AppAssetImage.twitterImage),
                            label: 'Twitter',
                            value: controller.profile.socialLinks.twitter,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onSocialInstagramButtonTap,
                            icon: Image.asset(AppAssetImage.instagramImage),
                            label: 'Instagram',
                            value: controller.profile.socialLinks.instagram,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onSocialLinkedInButtonTap,
                            icon: Image.asset(AppAssetImage.linkedInImage),
                            label: 'LinkedIn',
                            value: controller.profile.socialLinks.linkedin,
                          ),
                          const VerticalGap(5),
                          ProfileItemWidget(
                            onTap: controller.onSocialYoutubeButtonTap,
                            icon: Image.asset(AppAssetImage.youtubeImage),
                            label: 'Youtube',
                            value: controller.profile.socialLinks.youtube,
                          ),
                          const ScreenBottomGap(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
