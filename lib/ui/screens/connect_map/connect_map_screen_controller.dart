import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/api_responses/place_code_decoded_result.dart';
import 'package:waka/ui/screens/home_navigator/home_navigator_screen_controller.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/extensions/location.dart';
import 'package:waka/utils/google_api_repo.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/map_branding_helper.dart';
import 'package:waka/utils/helpers/map_helper.dart';

class ConnectMapScreenController extends GetxController {
  final homeNavScreenController = Get.find<HomeNavigatorScreenController>();
  Completer<bool> isGoogleMapControllerInitialized = Completer<bool>();
  PlaceCodeDecodedResult decodedResult = PlaceCodeDecodedResult();
  late GoogleMapViewController googleMapController;
  final connectMapMarkerID = 'connect_location';
  final myMapMarkerID = 'my_current_location';
  final nearestSuggestionLocationMapMarkerID = 'nearest_suggestion_location';
  Set<Marker> mapMarkers = {};
  final Set<Polyline> mapPolyLines = {};
  final routePolylineID = 'route_polyline';
  PersistentBottomSheetController? centerLocationBottomSheetController;
  bool _isLocationLoading = false;
  bool get isLocationLoading => _isLocationLoading;
  set isLocationLoading(bool value) {
    _isLocationLoading = value;
    update();
  }

  LocationPosition get lastCurrentLocation =>
      AppSingleton.instance.lastCurrentLocation;
  set lastCurrentLocation(LocationPosition value) {
    AppSingleton.instance.lastCurrentLocation = value;
  }

/*   Future<void> showCenterBottomSheet() async {
    if (scaffoldKey.currentContext == null) {
      return;
    }
    homeNavScreenController.isCenterNavTabActive = true;
    centerLocationBottomSheetController = showBottomSheet(
      context: scaffoldKey.currentContext!,
      builder: (context) => NearestSuggestionPersistantBottomSheet(),
    );
    await centerLocationBottomSheetController?.closed;
    homeNavScreenController.isCenterNavTabActive = false;
  } */

  void onGoogleMapCreated(GoogleMapViewController mapController) {
    isGoogleMapControllerInitialized.complete(true);
    googleMapController = mapController;
    unawaited(AppMapBrandingHelper.applyMapStyle(googleMapController));

    if (decodedResult.isEmpty) {
      return;
    }
    setDefaultMapMarker(
      latitude: decodedResult.lat,
      longitude: decodedResult.lng,
      mapMarkerID: connectMapMarkerID,
    );
    focusLocation(latitude: decodedResult.lat, longitude: decodedResult.lng);

    getRoutePolyline(
      startLocation: lastCurrentLocation,
      endLocation:
          LocationPosition(lat: decodedResult.lat, lng: decodedResult.lng),
    );
  }

  void openGoogleMapNavigation() {
    AppHelper.openGoogleMapNavigation(
      origin: lastCurrentLocation,
      destination:
          LocationPosition(lat: decodedResult.lat, lng: decodedResult.lng),
      destinationPlaceName: decodedResult.address,
    );
  }

  void onGetMyLocationButtonTap() async {
    isLocationLoading = true;
    final currenLocation = await AppMapHelper.getCurrentLocation();
    isLocationLoading = false;
    if (currenLocation.isEmpty) {
      return;
    }
    markMyLocation(
      latitude: currenLocation!.latitude!,
      longitude: currenLocation.longitude!,
    );
    focusLocation(
      latitude: currenLocation.latitude!,
      longitude: currenLocation.longitude!,
      shouldZoom: true,
    );
  }

  void onSearchPlaceTap() {
    if (AppHelper.validateUserLoggedIn(
          message: 'Please login to see your profile',
        ) ==
        false) {
      return;
    }
  }

  void onGoogleMapTapped(LatLng location) {
    focusLocation(latitude: location.latitude, longitude: location.longitude);
  }

  Future<void> focusLocation({
    required double latitude,
    required double longitude,
    bool shouldZoom = false,
  }) async {
    final latLng = LatLng(latitude: latitude, longitude: longitude);
    await isGoogleMapControllerInitialized.future;
    if (shouldZoom) {
      await googleMapController.setMaxZoomPreference(14);
    }
    googleMapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: latLng, zoom: 14),
      ),
    );
    AppSingleton.instance.defaultCameraPosition =
        CameraPosition(target: latLng, zoom: 14);
    update();
  }

  Future<void> markMyLocation({
    required double latitude,
    required double longitude,
  }) async {
    await isGoogleMapControllerInitialized.future;
    await removeMyMapMarker();
    await setDefaultMapMarker(
      latitude: latitude,
      longitude: longitude,
      mapMarkerID: myMapMarkerID,
    );
    update();
  }

  Future<void> markNearestSuggestionLocationMarker({
    required double latitude,
    required double longitude,
  }) async {
    await isGoogleMapControllerInitialized.future;
    removeNearestSuggestionLocationMapMarker();
    setDefaultMapMarker(
      latitude: latitude,
      longitude: longitude,
      mapMarkerID: nearestSuggestionLocationMapMarkerID,
    );
    focusLocation(latitude: latitude, longitude: longitude);
  }

  Future<void> removeMyMapMarker() async {
    await isGoogleMapControllerInitialized.future;
    mapMarkers.removeWhere((element) => element.markerId == myMapMarkerID);
    final googleMapMarkers = await googleMapController.getMarkers();
    final markersNeedToRemove = googleMapMarkers
        .where((element) => element?.markerId == myMapMarkerID)
        .toList();
    await googleMapController
        .removeMarkers(markersNeedToRemove.whereType<Marker>().toList());
    update();
  }

  Future<void> removeNearestSuggestionLocationMapMarker() async {
    await isGoogleMapControllerInitialized.future;
    mapMarkers.removeWhere(
      (element) => element.markerId == nearestSuggestionLocationMapMarkerID,
    );
    final googleMapMarkers = await googleMapController.getMarkers();
    final markersNeedToRemove = googleMapMarkers
        .where(
          (element) =>
              element?.markerId == nearestSuggestionLocationMapMarkerID,
        )
        .toList();
    await googleMapController
        .removeMarkers(markersNeedToRemove.whereType<Marker>().toList());
    update();
  }

  Future<void> setDefaultMapMarker({
    required double latitude,
    required double longitude,
    required String mapMarkerID,
  }) async {
    final latLng = LatLng(latitude: latitude, longitude: longitude);
    await isGoogleMapControllerInitialized.future;
    final markerKind = switch (mapMarkerID) {
      final id when id == myMapMarkerID => AppMapMarkerKind.currentLocation,
      final id when id == nearestSuggestionLocationMapMarkerID =>
        AppMapMarkerKind.destination,
      _ => AppMapMarkerKind.connectPoint,
    };
    final markerOptions = await AppMapBrandingHelper.createMarkerOptions(
      position: latLng,
      kind: markerKind,
    );
    mapMarkers.removeWhere((element) => element.markerId == mapMarkerID);
    mapMarkers.add(
      Marker(
        markerId: mapMarkerID,
        options: markerOptions,
      ),
    );

    await googleMapController.addMarkers([markerOptions]);
    update();
  }

  void computeCentroidThenFocusBoundOnMap(List<LocationPosition> points) async {
    final bound = AppMapHelper.computeCentroid(points);
    if (bound != null) {
      await isGoogleMapControllerInitialized.future;
      googleMapController
          .animateCamera(CameraUpdate.newLatLngBounds(bound, padding: 60));
      update();
    }

    // return LatLng(latitude, longitude);
  }

  Future<void> getRoutePolyline({
    required LocationPosition startLocation,
    required LocationPosition endLocation,
  }) async {
    final response = await GoogleAPIRepo.getRoutePolyLine(
      queries: {
        'origin': '${startLocation.lat},${startLocation.lng}',
        'destination': '${endLocation.lat},${endLocation.lng}',
        'sensor': 'false',
        'key': AppConstants.googleAPIKey,
      },
    );
    if (response?.status != 'OK') {
      return;
    }
    List<LatLng> pointLatLngs = [];
    for (final route in response!.routes) {
      pointLatLngs
          .addAll(AppMapHelper.decodePolyline(route.overviewPolyline.points));
    }

    setMapPolyLine(pointLatLngs);

    computeCentroidThenFocusBoundOnMap(
      pointLatLngs
          .map(
            (e) => LocationPosition(lat: e.latitude, lng: e.longitude),
          )
          .toList(),
    );
    update();
  }

  Future<void> setMapPolyLine(List<LatLng> pointLatLngs) async {
    await removeMapPolyLine();
    mapPolyLines.add(
      AppMapHelper.generateAppPolyline(
        polylineId: routePolylineID,
        points: pointLatLngs,
      ),
    );
    await googleMapController.addPolylines(
      mapPolyLines
          .map(
            (e) => e.options,
          )
          .toList(),
    );
  }

  Future<void> removeMapPolyLine() async {
    mapPolyLines
        .removeWhere((element) => element.polylineId == routePolylineID);
    final polyLines = await googleMapController.getPolylines();
    final removingPolyLines = polyLines
        .where((element) => (element?.polylineId == routePolylineID))
        .whereType<Polyline>()
        .toList();
    googleMapController.removePolylines(removingPolyLines);

    update();
  }

  void _getScreenParameter() {
    final argument = Get.arguments;
    if (argument is PlaceCodeDecodedResult) {
      decodedResult = argument;
    }
  }

  @override
  void onInit() {
    _getScreenParameter();
    isGoogleMapControllerInitialized = Completer();
    super.onInit();
  }

  @override
  void onClose() {
    if (!kIsWeb && isGoogleMapControllerInitialized.isCompleted) {
      googleMapController.clear();
    }
    super.onClose();
  }
}
