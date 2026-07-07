import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:waka/services/mobile_performance_service.dart';
import 'package:get/get.dart';
import 'package:waka/models/enums/ui/nearest_suggestion_screen_mode.dart';
import 'package:waka/ui/bottomsheets/nearest_suggestion/nearest_suggestion_persistant_bottom_sheet_controller.dart';
import 'package:waka/ui/bottomsheets/nearest_suggestion/nearest_suggestion_persistant_bottom_sheet_widgets.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/widgets/core_widgets/buttons.dart';
import 'package:waka/ui/widgets/core_widgets/other_widgets.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/routes.dart';
import 'package:waka/utils/helpers/helper.dart';

class NearestSuggestionPersistantBottomSheet extends StatelessWidget {
  const NearestSuggestionPersistantBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NearestSuggestionPersistantBottomSheetController>(
      init: NearestSuggestionPersistantBottomSheetController(),
      builder: (controller) => ConstrainedBox(
        constraints: BoxConstraints(maxHeight: context.height * 0.55),
        child: SidePaddedWidget(
          padding: 24,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VerticalGap(12),
              Center(
                child: Container(
                  height: 3,
                  width: 30,
                  decoration: ShapeDecoration(
                    shape: StadiumBorder(),
                    color: AppColor.grayText,
                  ),
                ),
              ),
              VerticalGap(12),
              Text(
                'Nearest suggestion',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              VerticalGap(5),
              DividerWidget(
                color: Color(0xFF9D9D9D),
              ),
              VerticalGap(15),
/*               Row(children: [
                Expanded(
                    child: NearestSuggestionTabWidget(
                  isSelected:
                      controller.currentTab == NearestSuggestionTab.hotel,
                  label: 'Hotel',
                  onTap: controller.onHotelTabTapped,
                )),
                HorizontalGap(10),
                Expanded(
                    child: NearestSuggestionTabWidget(
                  isSelected: controller.currentTab == NearestSuggestionTab.car,
                  label: 'Car',
                  onTap: controller.onCarTabTapped,
                )),
                HorizontalGap(10),
                Expanded(
                    child: NearestSuggestionTabWidget(
                  isSelected:
                      controller.currentTab == NearestSuggestionTab.restaurant,
                  label: 'Restaurant',
                  onTap: controller.onRestaurantTabTapped,
                )),
              ]), */
/*               SizedBox(
                height: 40,
                child: controller.isServiceCategoryLoading
                    ? Center(child: CircularProgressIndicator())
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final category = controller.categories[index];
                          return NearestSuggestionTabWidget(
                            imageUrl: category.image,
                            isSelected:
                                controller.selectedCategory.id == category.id,
                            label: category.name,
                            onTap: () => controller.onCategoryTapped(category),
                          );
                        },
                        separatorBuilder: (context, index) =>
                            const HorizontalGap(10),
                        itemCount: controller.categories.length,
                      ),
              ),
              VerticalGap(10),
              switch (controller.currentUIMode) {
                NearestSuggestionUIMode.category => const SizedBox.shrink(),
                NearestSuggestionUIMode.services => controller
                        .isServiceCategoryLoading
                    ? Center(child: CircularProgressIndicator())
                    : Expanded(
                        child: PagedListView.separated(
                          pagingController:
                              controller.nearbyServicesPagingController,
                          builderDelegate: CoreWidget.pagedChildBuilderDelegate<
                              NearbyServiceDetails>(
                            itemBuilder: (context, item, index) {
                              final service = item;
                              return RawButtonWidget(
                                borderRadiusValue: 6,
                                onTap: () =>
                                    controller.onServiceTapped(service),
                                child: DecoratedBox(
                                  position: DecorationPosition.background,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xFFDBDBDB),
                                      width: 0.6,
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal: 5,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                service.name,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              VerticalGap(5),
                                              Text(
                                                service.description,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Color(0xFF909090),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {
                                            AppHelper.openURLInBrowser(
                                              service.contacts.website,
                                            );
                                          },
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.webImage,
                                            ),
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {
                                            AppHelper.openPhoneNumber(
                                              service.contacts.phone,
                                            );
                                          },
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.callImage,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            noItemFoundIndicatorBuilder: (context) => Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox.square(
                                  dimension: 48,
                                  child:
                                      Image.asset(AppAssetImage.locationImage),
                                ),
                                const VerticalGap(10),
                                Text(
                                  'dis list na currently empty',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          separatorBuilder: (context, index) =>
                              const VerticalGap(5),
                        ),
                      ),
                NearestSuggestionUIMode.serviceDetails => controller
                        .isServiceDetailsLoading
                    ? Expanded(
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : controller.isServiceDetailsShrinked
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DecoratedBox(
                                position: DecorationPosition.background,
                                decoration: BoxDecoration(
                                  color: AppColor.primary,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                    horizontal: 5,
                                  ),
                                  child: Row(
                                    children: [
                                      IconButton(
                                        padding: EdgeInsets.zero,
                                        visualDensity: VisualDensity.compact,
                                        onPressed: controller
                                            .onServiceDetailsBackButtonTapped,
                                        icon: Icon(
                                          Icons.chevron_left,
                                          size: 30,
                                          color: Colors.white,
                                        ),
                                      ),
                                      HorizontalGap(5),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              controller
                                                  .selectedServiceDetails.name,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                              ),
                                            ),
                                            VerticalGap(5),
                                            Text(
                                              controller.selectedServiceDetails
                                                  .address,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      HorizontalGap(5),
                                      TightIconButtonWidget(
                                        onTap: () {
                                          AppHelper.openURLInBrowser(
                                            controller.selectedServiceDetails
                                                .contacts.email,
                                          );
                                        },
                                        icon: SizedBox.square(
                                          dimension: 14,
                                          child: Image.asset(
                                            AppAssetImage.webImage,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      HorizontalGap(5),
                                      TightIconButtonWidget(
                                        onTap: () {
                                          AppHelper.openPhoneNumber(
                                            controller.selectedServiceDetails
                                                .contacts.phone,
                                          );
                                        },
                                        icon: SizedBox.square(
                                          dimension: 14,
                                          child: Image.asset(
                                            AppAssetImage.callImage,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      const HorizontalGap(8),
                                      TightIconButtonWidget(
                                        onTap: () {
                                          controller.isServiceDetailsShrinked =
                                              !controller
                                                  .isServiceDetailsShrinked;
                                        },
                                        icon: Center(
                                          child: Icon(
                                            controller.isServiceDetailsShrinked
                                                ? Icons.keyboard_arrow_up
                                                : Icons.keyboard_arrow_down,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const VerticalGap(30),
                            ],
                          )
                        : Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  DecoratedBox(
                                    position: DecorationPosition.background,
                                    decoration: BoxDecoration(
                                      color: AppColor.primary,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                        horizontal: 5,
                                      ),
                                      child: Row(
                                        children: [
                                          IconButton(
                                            padding: EdgeInsets.zero,
                                            visualDensity:
                                                VisualDensity.compact,
                                            onPressed: controller
                                                .onServiceDetailsBackButtonTapped,
                                            icon: Icon(
                                              Icons.chevron_left,
                                              size: 30,
                                              color: Colors.white,
                                            ),
                                          ),
                                          HorizontalGap(5),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  controller
                                                      .selectedServiceDetails
                                                      .name,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w700,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                                VerticalGap(5),
                                                Text(
                                                  controller
                                                      .selectedServiceDetails
                                                      .address,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          HorizontalGap(5),
                                          TightIconButtonWidget(
                                            onTap: () {
                                              AppHelper.openURLInBrowser(
                                                controller
                                                    .selectedServiceDetails
                                                    .contacts
                                                    .email,
                                              );
                                            },
                                            icon: SizedBox.square(
                                              dimension: 14,
                                              child: Image.asset(
                                                AppAssetImage.webImage,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                          HorizontalGap(5),
                                          TightIconButtonWidget(
                                            onTap: () {
                                              AppHelper.openPhoneNumber(
                                                controller
                                                    .selectedServiceDetails
                                                    .contacts
                                                    .phone,
                                              );
                                            },
                                            icon: SizedBox.square(
                                              dimension: 14,
                                              child: Image.asset(
                                                AppAssetImage.callImage,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                          const HorizontalGap(8),
                                          TightIconButtonWidget(
                                            onTap: () {
                                              controller
                                                      .isServiceDetailsShrinked =
                                                  !controller
                                                      .isServiceDetailsShrinked;
                                            },
                                            icon: Center(
                                              child: Icon(
                                                controller
                                                        .isServiceDetailsShrinked
                                                    ? Icons.keyboard_arrow_up
                                                    : Icons.keyboard_arrow_down,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const VerticalGap(14),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      VerticalGap(5),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  controller
                                                      .selectedServiceDetails
                                                      .name,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                Text(
                                                  controller
                                                      .selectedServiceDetails
                                                      .address,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    color: AppColor.grayText,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const HorizontalGap(5),
                                          if (AppSingleton.instance
                                              .lastCurrentLocation.isSet)
                                            FloatingActionButton.small(
                                              child: SizedBox.square(
                                                dimension: 24,
                                                child: Image.asset(
                                                  AppAssetImage.connectImage,
                                                ),
                                              ),
                                              onPressed: () {
                                                final originLocation =
                                                    AppSingleton.instance
                                                        .lastCurrentLocation;
                                                final originLat =
                                                    originLocation.lat;
                                                final originLng =
                                                    originLocation.lng;
                                                final destinationLocation =
                                                    controller
                                                        .selectedServiceDetails
                                                        .position;
                                                final destinationLat =
                                                    destinationLocation.lat;
                                                final destinationLng =
                                                    destinationLocation.lng;
                                                AppHelper
                                                    .openGoogleMapNavigation(
                                                  origin: originLocation,
                                                  destination:
                                                      destinationLocation,
                                                  destinationPlaceName:
                                                      controller
                                                          .selectedService.name,
                                                );
                                              },
                                            ),
                                        ],
                                      ),
                                      const VerticalGap(10),
                                      SizedBox(
                                        height: 50,
                                        child: ListView.separated(
                                          scrollDirection: Axis.horizontal,
                                          itemBuilder: (context, index) {
                                            final image = controller
                                                .selectedServiceDetails
                                                .images[index];
                                            return RawButtonWidget(
                                              onTap: () {
                                                Get.toNamed(
                                                  AppRoutes.imageZoom,
                                                  arguments: image,
                                                );
                                              },
                                              child: SizedBox(
                                                height: 50,
                                                width: 70,
                                                child: CachedNetworkImage(
                                                  imageUrl: image,
                                                  cacheManager:
                                                      WakaImageCacheManager
                                                          .instance,
                                                  memCacheHeight: 150,
                                                  memCacheWidth: 210,
                                                  maxHeightDiskCache: 150,
                                                  maxWidthDiskCache: 210,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            );
                                          },
                                          separatorBuilder: (context, index) =>
                                              const HorizontalGap(5),
                                          itemCount: controller
                                              .selectedServiceDetails
                                              .images
                                              .length,
                                        ),
                                      ),
                                      const VerticalGap(10),
                                      Text(
                                        'Pricing: ${controller.selectedService.price.toFormattedAmount()}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColor.primary,
                                        ),
                                      ),
                                      const VerticalGap(5),
                                      Text(
                                        'Description: ',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColor.primary,
                                        ),
                                      ),
                                      const VerticalGap(10),
                                      Text(
                                        controller
                                            .selectedServiceDetails.description,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: AppColor.grayText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const VerticalGap(30),
                                ],
                              ),
                            ),
                          ),
                _ => const SizedBox.shrink(),
              }, */
              // Content for google nearest services
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final category = controller.nearbyServiceCategories[index];
                    return NearestSuggestionTabWidget(
                      isSelected:
                          controller.selectedNearbyServiceCategory.typeName ==
                              category.typeName,
                      label: category.viewableName,
                      onTap: () =>
                          controller.onNearbyServiceCategoryTapped(category),
                    );
                  },
                  separatorBuilder: (context, index) => const HorizontalGap(10),
                  itemCount: controller.nearbyServiceCategories.length,
                ),
              ),
              VerticalGap(10),
              switch (controller.currentUIMode) {
                NearestSuggestionUIMode.category => const SizedBox.shrink(),
                NearestSuggestionUIMode.services => controller
                        .isGoogleNearbyServiceLoading
                    ? Center(child: CircularProgressIndicator())
                    : Expanded(
                        child: /* PagedListView.separated(
                          pagingController:
                              controller.nearbyServicesPagingController,
                          builderDelegate: CoreWidget.pagedChildBuilderDelegate<
                              NearbyServiceDetails>(
                            itemBuilder: (context, item, index) {
                              final service = item;
                              return RawButtonWidget(
                                borderRadiusValue: 6,
                                onTap: () =>
                                    controller.onServiceTapped(service),
                                child: DecoratedBox(
                                  position: DecorationPosition.background,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xFFDBDBDB),
                                      width: 0.6,
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal: 5,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                service.name,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              VerticalGap(5),
                                              Text(
                                                service.description,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Color(0xFF909090),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {
                                            AppHelper.openURLInBrowser(
                                              service.contacts.website,
                                            );
                                          },
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.webImage,
                                            ),
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {
                                            AppHelper.openPhoneNumber(
                                              service.contacts.phone,
                                            );
                                          },
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.callImage,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            noItemFoundIndicatorBuilder: (context) => Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox.square(
                                  dimension: 48,
                                  child:
                                      Image.asset(AppAssetImage.locationImage),
                                ),
                                const VerticalGap(10),
                                Text(
                                  'dis list na currently empty',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          separatorBuilder: (context, index) =>
                              const VerticalGap(5),
                        ), */
                            ListView.separated(
                          itemBuilder: (context, index) {
                            final service =
                                controller.nearbyServicesFromGoogle[index];
                            return RawButtonWidget(
                              borderRadiusValue: 6,
                              onTap: () => controller
                                  .onGoogleNearbyServiceTapped(service),
                              child: DecoratedBox(
                                position: DecorationPosition.background,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Color(0xFFDBDBDB),
                                    width: 0.6,
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                    horizontal: 5,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              service.name,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                color: Colors.black,
                                              ),
                                            ),
                                            VerticalGap(5),
                                            Text(
                                              service.vicinity,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Color(0xFF909090),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      HorizontalGap(5),
/*                                         TightIconButtonWidget(
                                          onTap: () {
                                            AppHelper.openURLInBrowser(
                                              service.contacts.website,
                                            );
                                          },
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.webImage,
                                            ),
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {
                                            AppHelper.openPhoneNumber(
                                              service.contacts.phone,
                                            );
                                          },
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.callImage,
                                            ),
                                          ),
                                        ), */
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          separatorBuilder: (context, index) =>
                              const VerticalGap(5),
                          itemCount: controller.nearbyServicesFromGoogle.length,
                        ),
                      ),
                NearestSuggestionUIMode.serviceDetails => controller
                        .isServiceDetailsShrinked
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          DecoratedBox(
                            position: DecorationPosition.background,
                            decoration: BoxDecoration(
                              color: AppColor.primary,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8,
                                horizontal: 5,
                              ),
                              child: Row(
                                children: [
                                  IconButton(
                                    padding: EdgeInsets.zero,
                                    visualDensity: VisualDensity.compact,
                                    onPressed: controller
                                        .onServiceDetailsBackButtonTapped,
                                    icon: Icon(
                                      Icons.chevron_left,
                                      size: 30,
                                      color: Colors.white,
                                    ),
                                  ),
                                  HorizontalGap(5),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller
                                              .selectedNearbyServicesFromGoogle
                                              .name,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white,
                                          ),
                                        ),
                                        VerticalGap(5),
                                        Text(
                                          controller
                                              .selectedNearbyServicesFromGoogle
                                              .vicinity,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  HorizontalGap(5),
/*                                   TightIconButtonWidget(
                                    onTap: () {
                                      AppHelper.openURLInBrowser(
                                        controller.selectedServiceDetails
                                            .contacts.email,
                                      );
                                    },
                                    icon: SizedBox.square(
                                      dimension: 14,
                                      child: Image.asset(
                                        AppAssetImage.webImage,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  HorizontalGap(5),
                                  TightIconButtonWidget(
                                    onTap: () {
                                      AppHelper.openPhoneNumber(
                                        controller.selectedServiceDetails
                                            .contacts.phone,
                                      );
                                    },
                                    icon: SizedBox.square(
                                      dimension: 14,
                                      child: Image.asset(
                                        AppAssetImage.callImage,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ), */
                                  const HorizontalGap(8),
                                  TightIconButtonWidget(
                                    onTap: () {
                                      controller.isServiceDetailsShrinked =
                                          !controller.isServiceDetailsShrinked;
                                    },
                                    icon: Center(
                                      child: Icon(
                                        controller.isServiceDetailsShrinked
                                            ? Icons.keyboard_arrow_up
                                            : Icons.keyboard_arrow_down,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const VerticalGap(30),
                        ],
                      )
                    : Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DecoratedBox(
                                position: DecorationPosition.background,
                                decoration: BoxDecoration(
                                  color: AppColor.primary,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                    horizontal: 5,
                                  ),
                                  child: Row(
                                    children: [
                                      IconButton(
                                        padding: EdgeInsets.zero,
                                        visualDensity: VisualDensity.compact,
                                        onPressed: controller
                                            .onServiceDetailsBackButtonTapped,
                                        icon: Icon(
                                          Icons.chevron_left,
                                          size: 30,
                                          color: Colors.white,
                                        ),
                                      ),
                                      HorizontalGap(5),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              controller
                                                  .selectedNearbyServicesFromGoogle
                                                  .name,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                              ),
                                            ),
                                            VerticalGap(5),
                                            Text(
                                              controller
                                                  .selectedNearbyServicesFromGoogle
                                                  .vicinity,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      HorizontalGap(5),
/*                                       TightIconButtonWidget(
                                        onTap: () {
                                          AppHelper.openURLInBrowser(
                                            controller.selectedServiceDetails
                                                .contacts.email,
                                          );
                                        },
                                        icon: SizedBox.square(
                                          dimension: 14,
                                          child: Image.asset(
                                            AppAssetImage.webImage,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      HorizontalGap(5),
                                      TightIconButtonWidget(
                                        onTap: () {
                                          AppHelper.openPhoneNumber(
                                            controller.selectedServiceDetails
                                                .contacts.phone,
                                          );
                                        },
                                        icon: SizedBox.square(
                                          dimension: 14,
                                          child: Image.asset(
                                            AppAssetImage.callImage,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ), 
                                      const HorizontalGap(8), */
                                      TightIconButtonWidget(
                                        onTap: () {
                                          controller.isServiceDetailsShrinked =
                                              !controller
                                                  .isServiceDetailsShrinked;
                                        },
                                        icon: Center(
                                          child: Icon(
                                            controller.isServiceDetailsShrinked
                                                ? Icons.keyboard_arrow_up
                                                : Icons.keyboard_arrow_down,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const VerticalGap(14),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  VerticalGap(5),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              controller
                                                  .selectedNearbyServicesFromGoogle
                                                  .name,
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            Text(
                                              controller
                                                  .selectedNearbyServicesFromGoogle
                                                  .vicinity,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: AppColor.grayText,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const HorizontalGap(5),
                                      if (AppSingleton
                                          .instance.lastCurrentLocation.isSet)
                                        FloatingActionButton.small(
                                          child: SizedBox.square(
                                            dimension: 24,
                                            child: Image.asset(
                                              AppAssetImage.connectImage,
                                            ),
                                          ),
                                          onPressed: () {
                                            final originLocation = AppSingleton
                                                .instance.lastCurrentLocation;
                                            final destinationLocation = controller
                                                .selectedNearbyServicesFromGoogle
                                                .geometry
                                                .location;
                                            AppHelper.openGoogleMapNavigation(
                                              origin: originLocation,
                                              destination: destinationLocation,
                                              destinationPlaceName: controller
                                                  .selectedService.name,
                                            );
                                          },
                                        ),
                                    ],
                                  ),
                                  const VerticalGap(10),
                                  SizedBox(
                                    height: 50,
                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context, index) {
                                        final image = controller
                                            .selectedNearbyServicesFromGoogle
                                            .photos[index];
                                        return RawButtonWidget(
                                          onTap: () {
                                            Get.toNamed(
                                              AppRoutes.imageZoom,
                                              arguments: image.getPhotoUrl(),
                                            );
                                          },
                                          child: SizedBox(
                                            height: 50,
                                            width: 70,
                                            child: CachedNetworkImage(
                                              imageUrl: image.getPhotoUrl(),
                                              cacheManager:
                                                  WakaImageCacheManager
                                                      .instance,
                                              memCacheHeight: 150,
                                              memCacheWidth: 210,
                                              maxHeightDiskCache: 150,
                                              maxWidthDiskCache: 210,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        );
                                      },
                                      separatorBuilder: (context, index) =>
                                          const HorizontalGap(5),
                                      itemCount: controller
                                          .selectedNearbyServicesFromGoogle
                                          .photos
                                          .length,
                                    ),
                                  ),
                                  const VerticalGap(10),
/*                                   Text(
                                    'Pricing: ${controller.selectedService.price.toFormattedAmount()}',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.primary,
                                    ),
                                  ),
                                  const VerticalGap(5), */
                                  Text(
                                    'Description: ',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.primary,
                                    ),
                                  ),
                                  const VerticalGap(10),
                                  Text(
                                    controller.selectedNearbyServicesFromGoogle
                                        .vicinity,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColor.grayText,
                                    ),
                                  ),
                                  const VerticalGap(10),
                                  Text(
                                    'Rating: ${controller.selectedNearbyServicesFromGoogle.rating.toStringAsFixed(1)} star (${controller.selectedNearbyServicesFromGoogle.userRatingsTotal} reviews)',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.primary,
                                    ),
                                  ),
                                  const VerticalGap(10),
                                ],
                              ),
                              const VerticalGap(30),
                            ],
                          ),
                        ),
                      ),
                _ => const SizedBox.shrink(),
              },

/*               controller.currentTab == NearestSuggestionTab.none
                  ? SizedBox.shrink()
                  : Expanded(
                      child: switch (controller.currentUIMode) {
                        NearestSuggestionUIMode.hotelList => ListView.separated(
                            itemBuilder: (context, index) {
                              final category = controller.categories[index];
                              return RawButtonWidget(
                                borderRadiusValue: 6,
                                onTap: () =>
                                    controller.onHotelListItemTapped(index),
                                child: DecoratedBox(
                                  position: DecorationPosition.background,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: Color(0xFFDBDBDB),
                                      width: 0.6,
                                    ),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal: 5,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                category.name,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              VerticalGap(5),
                                              Text(
                                                category.description,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Color(0xFF909090),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {},
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.webImage,
                                            ),
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {},
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.callImage,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            separatorBuilder: (context, index) =>
                                const VerticalGap(5),
                            itemCount: controller.categories.length,
                          ),
                        NearestSuggestionUIMode.hotelDetails =>
                          SingleChildScrollView(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                DecoratedBox(
                                  position: DecorationPosition.background,
                                  decoration: BoxDecoration(
                                    color: AppColor.primary,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal: 5,
                                    ),
                                    child: Row(
                                      children: [
                                        IconButton(
                                          padding: EdgeInsets.zero,
                                          visualDensity: VisualDensity.compact,
                                          onPressed: controller
                                              .onHotelDetailsBackButtonTapped,
                                          icon: Icon(
                                            Icons.chevron_left,
                                            size: 30,
                                            color: Colors.white,
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Title',
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.white,
                                                ),
                                              ),
                                              VerticalGap(5),
                                              Text(
                                                'Subtitle',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {},
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.webImage,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        HorizontalGap(5),
                                        TightIconButtonWidget(
                                          onTap: () {},
                                          icon: SizedBox.square(
                                            dimension: 14,
                                            child: Image.asset(
                                              AppAssetImage.callImage,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        _ => Center(
                            child: Text(
                              'Coming soon',
                              style: TextStyle(fontSize: 24),
                            ),
                          ),
                      },
                    ), */
              VerticalGap(5),
            ],
          ),
        ),
      ),
    );
  }
}
