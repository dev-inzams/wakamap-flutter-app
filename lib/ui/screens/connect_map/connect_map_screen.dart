import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:waka/ui/constants/colors.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/screens/connect_map/connect_map_screen_controller.dart';
import 'package:waka/ui/widgets/core_widgets/spaces.dart';
import 'package:waka/utils/app_singleton.dart';

class ConnectMapScreen extends StatelessWidget {
  const ConnectMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ConnectMapScreenController>(
      init: ConnectMapScreenController(),
      global: true,
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text('Found location'),
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: kIsWeb
                  ? Container(
                      color: AppColor.background,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: const Text(
                        'Map view is not available on web for this screen.\nUse Android or iOS for map navigation.',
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
                    ),
            ),
          ],
        ),
        floatingActionButton: kIsWeb
            ? null
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (controller.lastCurrentLocation.isSet)
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FloatingActionButton(
                          onPressed: controller.openGoogleMapNavigation,
                          child: SizedBox.square(
                            dimension: 24,
                            child: Image.asset(AppAssetImage.connectImage),
                          ),
                        ),
                        const VerticalGap(12),
                      ],
                    ),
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
    );
  }
}
