import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/api_responses/place_prediction/prediction.dart';
import 'package:waka/ui/bottomsheets/nearest_suggestion/nearest_suggestion_persistant_bottom_sheet.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/screens/home_navigator/home/home_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/ui/widgets/core_widgets/text_fields.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/helpers/helper.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottomViewPadding = context.mediaQueryViewPadding.bottom;
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      global: true,
      builder: (controller) => Scaffold(
        body: SlidingUpPanel(
          controller: controller.panelController,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(40),
            topRight: Radius.circular(40),
          ),
          color: AppColor.background,
          boxShadow: null,
          minHeight: 120 + bottomViewPadding,
          maxHeight: MediaQuery.of(context).size.height * 0.6,
          panel: NearestSuggestionPersistantBottomSheet(),
          panelSnapping: true,
          defaultPanelState: PanelState.CLOSED,
          onPanelOpened: () {
            // controller.homeNavScreenController.currentIndex = 2;
          },
          onPanelClosed: () {
            controller.homeNavScreenController.currentIndex = 0;
          },
          body: Stack(
            children: [
              Positioned.fill(
                child: kIsWeb
                    ? Container(
                        color: AppColor.background,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: const Text(
                          'Map view is not available on web for this build.\nUse Android or iOS for map navigation.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColor.grayText,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : GoogleMapsMapView(
                        initialMapType: MapType.normal,
                        initialMapToolbarEnabled: true,
                        initialZoomControlsEnabled: true,
                        // myLocationEnabled: false,
                        // myLocationButtonEnabled: true,
                        initialCompassEnabled: true,
                        initialZoomGesturesEnabled: true,
                        // markers: controller.mapMarkers,
                        // polylines: controller.mapPolyLines,
                        initialCameraPosition:
                            AppSingleton.instance.defaultCameraPosition,
                        onViewCreated: controller.onGoogleMapCreated,
                        onMapClicked: controller.onGoogleMapTapped,
                        onCameraMoveStarted: (cameraPosition, isStartedMove) {
                          if (controller.focusSearchBox.hasFocus) {
                            controller.focusSearchBox.unfocus();
                          }
                        },
                      ),
              ),
              PositionedDirectional(
                bottom: controller.homeNavScreenController.isCenterNavTabActive
                    ? (280 + bottomViewPadding)
                    : (180 + bottomViewPadding),
                end: 24,
                child: kIsWeb
                    ? const SizedBox.shrink()
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [],
                          ),
                          if (controller.selectedSearchResultLocation.isSet)
                            const VerticalGap(12),
                          if (controller.selectedSearchResultLocation.isSet &&
                              AppSingleton.instance.lastCurrentLocation.isSet)
                            FloatingActionButton(
                              onPressed: () {
                                AppHelper.openGoogleMapNavigation(
                                  origin:
                                      AppSingleton.instance.lastCurrentLocation,
                                  destination:
                                      controller.selectedSearchResultLocation,
                                );
                              },
                              child: SizedBox.square(
                                dimension: 32,
                                child: Image.asset(
                                  AppAssetImage.connectImage,
                                ),
                              ),
                            ),
                          if (controller.selectedSearchResultLocation.isSet)
                            const VerticalGap(12),
                          FloatingActionButton(
                            onPressed: controller.onGetMyLocationButtonTap,
                            child: controller.isLocationLoading
                                ? SizedBox.square(
                                    dimension: 24,
                                    child: CircularProgressIndicator(),
                                  )
                                : Icon(Icons.my_location_outlined),
                          ),
                        ],
                      ),
              ),
              Positioned(
                top: 10,
                left: 24,
                right: 24,
                child: kIsWeb
                    ? const SizedBox.shrink()
                    : AppAutocompleteWidget<Prediction>(
                        focusNode: controller.focusSearchBox,
                        textEditingController: controller.searchTextController,
                        isLoading: controller.isSearchLocationLoading,
                        hintText: 'Search for places or address',
                        prefixIcon: Icon(Icons.search),
                        optionsBuilder: (query) async {
                          controller.searchLocation(
                            query,
                          );
                          return await controller.searchOptions.future;
                        },
                        optionWidget: (option, isHighlighted) => Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                color: AppColor.bodyTextColor,
                              ),
                              /* <-------- 10px width gap --------> */
                              const HorizontalGap(13),
                              Expanded(
                                child: Text(
                                  option.description!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColor.bodyTextColor,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        onOptionSelected: (option) {
                          controller.setLocation(option);
                        },
                        onCrossTap: () {
                          controller.searchTextController.clear();
                          controller.removeNearestSuggestionLocationMapMarker();
                          controller.removeMapPolyLine();
                          controller.selectedSearchResultLocation =
                              LocationPosition();
                          controller.update();
                        },
                      ), /* TextFormFieldWidget(
                    isReadOnly: true,
                    hintText: 'Search for places or address',
                    prefixIcon: Icon(Icons.search),
                    onTap: controller.onSearchPlaceTap,
                  ), */
              ),
            ],
          ),
        ),
      ),
    );
  }
}
