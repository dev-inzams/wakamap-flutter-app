import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/api_responses/place_prediction/prediction.dart';
import 'package:waka/ui/bottomsheets/nearest_suggestion/nearest_suggestion_persistant_bottom_sheet_controller.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/ui/screens/home_navigator/home_navigator_screen_controller.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/debouncer.dart';
import 'package:waka/utils/google_api_repo.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/map_branding_helper.dart';
import 'package:waka/utils/helpers/map_helper.dart';

class HomeScreenController extends GetxController {
  final homeNavScreenController = Get.find<HomeNavigatorScreenController>();
  final localStorageService = Get.find<AppLocalStorageService>();
  final PanelController panelController = PanelController();
  FocusNode focusSearchBox = FocusNode();
  Completer<Iterable<Prediction>> searchOptions = Completer();
  final Debouncer debouncer =
      Debouncer(delay: const Duration(milliseconds: 600));
  TextEditingController searchTextController = TextEditingController();
  Completer<bool> isGoogleMapControllerInitialized = Completer<bool>();
  late GoogleMapViewController googleMapController;
  final myMapMarkerID = 'my_current_location';
  final nearestSuggestionLocationMapMarkerID = 'nearest_suggestion_location';
  List<Marker?> myMapMarkers = [];
  List<Marker?> destinationMapMarkers = [];
  List<Polyline?> mapPolyLines = [];
  final routePolylineID = 'route_polyline';
  PersistentBottomSheetController? centerLocationBottomSheetController;
  LocationPosition selectedSearchResultLocation = LocationPosition();
  bool _isLocationLoading = false;
  bool get isLocationLoading => _isLocationLoading;
  set isLocationLoading(bool value) {
    _isLocationLoading = value;
    update();
  }

  bool _isSearchLocationLoading = false;
  bool get isSearchLocationLoading => _isSearchLocationLoading;
  set isSearchLocationLoading(bool value) {
    _isSearchLocationLoading = value;
    update();
  }

  LocationPosition get lastCurrentLocation =>
      AppSingleton.instance.lastCurrentLocation;
  set lastCurrentLocation(LocationPosition value) {
    AppSingleton.instance.lastCurrentLocation = value;
  }

  Future<void> showCenterBottomSheet() async {
/*     if (scaffoldKey.currentContext == null) {
      return;
    }
    homeNavScreenController.isCenterNavTabActive = true;
    centerLocationBottomSheetController = showBottomSheet(
      context: scaffoldKey.currentContext!,
      builder: (context) => NearestSuggestionPersistantBottomSheet(),
    );
    await centerLocationBottomSheetController?.closed;
    HomeScreenController.homeScreenController
        ?.removeNearestSuggestionLocationMapMarker();
    homeNavScreenController.isCenterNavTabActive = false; */
    // selectedSearchResultLocation = LocationPosition();
    await panelController.show();
    await panelController.animatePanelToPosition(0);
    homeNavScreenController.isCenterNavTabActive = true;
    unawaited(
      NearestSuggestionPersistantBottomSheetController.instance
          ?.loadInitialNearbyServicesIfNeeded(),
    );
    update();
  }

  void onGoogleMapCreated(GoogleMapViewController mapController) {
    isGoogleMapControllerInitialized.complete(true);
    googleMapController = mapController;
    unawaited(AppMapBrandingHelper.applyMapStyle(googleMapController));
    if (lastCurrentLocation.isSet) {
      markMyLocation(
        latitude: lastCurrentLocation.lat,
        longitude: lastCurrentLocation.lng,
      );
      focusLocation(
        latitude: lastCurrentLocation.lat,
        longitude: lastCurrentLocation.lng,
      );
    }
  }

  Future<void> setLocation(
    Prediction? prediction,
  ) async {
    if (prediction == null) {
      return;
    }
    isSearchLocationLoading = true;
    final response = await GoogleAPIRepo.getPlaceDetails(
      queries: {
        'placeid': prediction.placeId ?? '',
        'key': AppConstants.googleAPIKey,
      },
    );
    isSearchLocationLoading = false;
    if (response == null) {
      return;
    }
    double lat = AppConstants.unknownLatLngValue;
    double lng = AppConstants.unknownLatLngValue;
    try {
      final location = response['result']['geometry']['location'];
      lat = location['lat'];
      lng = location['lng'];
    } catch (e) {
      return;
    }
    selectedSearchResultLocation = LocationPosition(lat: lat, lng: lng);
    final latitude = lat;
    final longitude = lng;

    markNearestSuggestionLocationMarker(
      latitude: latitude,
      longitude: longitude,
    );
    focusLocation(
      latitude: latitude,
      longitude: longitude,
    );
    if (lastCurrentLocation.isUnset) {
      return;
    }
    getRoutePolyline(
      startLocation: lastCurrentLocation,
      endLocation: LocationPosition(lat: latitude, lng: longitude),
    );
    update();
  }

  void onGetMyLocationButtonTap() async {
    await getMyLocationAndShowOnMap();
  }

  Future<LocationPosition> getMyLocationAndShowOnMap() async {
    final currentLocation = await getMyLocation();
    if (currentLocation.isUnset) {
      return currentLocation;
    }
    await markMyLocation(
      latitude: lastCurrentLocation.lat,
      longitude: lastCurrentLocation.lng,
    );
    await focusLocation(
      latitude: lastCurrentLocation.lat,
      longitude: lastCurrentLocation.lng,
    );
    return currentLocation;
  }

  Future<LocationPosition> getMyLocation() async {
    isLocationLoading = true;
    final currentLocation = await AppMapHelper.getCurrentLocationPosition();
    isLocationLoading = false;
    return currentLocation;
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
  }) async {
    final latLng = LatLng(latitude: latitude, longitude: longitude);
    await isGoogleMapControllerInitialized.future;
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
    await removeNearestSuggestionLocationMapMarker();
    setDefaultMapMarker(
      latitude: latitude,
      longitude: longitude,
      mapMarkerID: nearestSuggestionLocationMapMarkerID,
    );
    focusLocation(latitude: latitude, longitude: longitude);
    getRoutePolyline(
      startLocation: lastCurrentLocation,
      endLocation: LocationPosition(lat: latitude, lng: longitude),
    );
  }

  Future<void> removeMyMapMarker() async {
    await isGoogleMapControllerInitialized.future;
    try {
/*       final removingMarkers = myMapMarkers
          .where((element) => element?.markerId == myMapMarkerID)
          .whereType<Marker>()
          .toList(); */
      await googleMapController
          .removeMarkers(myMapMarkers.whereType<Marker>().toList());
      myMapMarkers.clear();
    } catch (e) {
      log(e.toString());
    }
/*     final googleMapMarkers = await googleMapController.getMarkers();
    final markersNeedToRemove = googleMapMarkers
        .where((element) => element?.markerId == myMapMarkerID)
        .toList();
    await googleMapController
        .removeMarkers(markersNeedToRemove.whereType<Marker>().toList());
    await googleMapController.clearMarkers(); */
    update();
  }

  Future<void> removeNearestSuggestionLocationMapMarker() async {
    await isGoogleMapControllerInitialized.future;
    try {
/*       myMapMarkers.removeWhere(
        (element) => element?.markerId == nearestSuggestionLocationMapMarkerID,
      ); */
      await googleMapController
          .removeMarkers(destinationMapMarkers.whereType<Marker>().toList());
      destinationMapMarkers.clear();
    } catch (e) {
      log(e.toString());
    }
/*     final googleMapMarkers = await googleMapController.getMarkers();
    final markersNeedToRemove = googleMapMarkers
        .where((element) =>
            element?.markerId == nearestSuggestionLocationMapMarkerID)
        .toList();
    await googleMapController
        .removeMarkers(markersNeedToRemove.whereType<Marker>().toList());
    await googleMapController.clearMarkers(); */
    removeMapPolyLine();
    update();
  }

  Future<void> setDefaultMapMarker({
    required double latitude,
    required double longitude,
    required String mapMarkerID,
  }) async {
    try {
      final latLng = LatLng(latitude: latitude, longitude: longitude);
      await isGoogleMapControllerInitialized.future;
      final kind = mapMarkerID == myMapMarkerID
          ? AppMapMarkerKind.currentLocation
          : AppMapMarkerKind.destination;
      final markerOptions = await AppMapBrandingHelper.createMarkerOptions(
        position: latLng,
        kind: kind,
      );
/*       final isMarkerAdded = myMapMarkers.add(
        Marker(
          markerId: mapMarkerID,
          options: MarkerOptions(position: latLng),
        ),
      );
      final markers = await googleMapController.getMarkers();
      final isGoogleMarkerAdded = markers.firstWhereOrNull(
              (element) => element?.markerId == mapMarkerID) !=
          null;
      if (isGoogleMarkerAdded) {
        await googleMapController.updateMarkers([
          Marker(
            markerId: mapMarkerID,
            options: MarkerOptions(position: latLng),
          )
        ]);
      } else {
      } */
      if (mapMarkerID == myMapMarkerID) {
        myMapMarkers
            .addAll(await googleMapController.addMarkers([markerOptions]));
      } else if (mapMarkerID == nearestSuggestionLocationMapMarkerID) {
        destinationMapMarkers
            .addAll(await googleMapController.addMarkers([markerOptions]));
      }
    } catch (e) {
      log(e.toString());
    }
/*     await googleMapController.addMarkers(
      mapMarkers
          .map(
            (e) => e.options,
          )
          .toList(),
    ); */
    update();
  }

  void searchLocation(String query) {
    // isLoading = true;
    searchOptions = Completer();
    debouncer.debounce(
      () async {
        isSearchLocationLoading = true;
        final options = await getSearchLocations(query);
        isSearchLocationLoading = false;
        if (searchOptions.isCompleted == false) {
          searchOptions.complete(options);
        }
        update();
      },
    );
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

  Future<List<Prediction>> getSearchLocations(
    String? text,
  ) async {
    if (text != null && text.isNotEmpty) {
      try {
        final response = await GoogleAPIRepo.placeQueryAutoComplete(
          queries: {'input': text, 'key': AppConstants.googleAPIKey},
        );
        return response?.predictions ?? [];
      } catch (e) {
        log(e.toString());
      }
    }
    return [];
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
    await isGoogleMapControllerInitialized.future;
    try {
/*   await removeMapPolyLine();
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
  ); */
      mapPolyLines.addAll(
        await googleMapController.addPolylines([
          AppMapHelper.generateAppPolyline(
            polylineId: routePolylineID,
            points: pointLatLngs,
          ).options,
        ]),
      );
    } catch (e) {
      log(e.toString());
    }
  }

  Future<void> removeMapPolyLine() async {
    await isGoogleMapControllerInitialized.future;
    try {
/*       mapPolyLines
          .removeWhere((element) => element.polylineId == routePolylineID);
      final polyLines = await googleMapController.getPolylines();
      final removingPolyLines = polyLines
          .where((element) => (element?.polylineId == routePolylineID))
          .whereType<Polyline>()
          .toList(); */
      await googleMapController
          .removePolylines(mapPolyLines.whereType<Polyline>().toList());
      mapPolyLines.clear();
    } catch (e) {
      log(e.toString());
    }
    update();
  }

  void _attachListeners() {
    focusSearchBox.addListener(
      () {
        try {
          if (focusSearchBox.hasFocus == false) {
            if (searchOptions.isCompleted == false) {
              searchOptions.complete([]);
            }
          }
        } catch (e) {
          log(e.toString());
        }
      },
    );
  }

  @override
  void onInit() {
    isGoogleMapControllerInitialized = Completer();
    _attachListeners();
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    if (!kIsWeb) {
      onGetMyLocationButtonTap();
    }
  }

  @override
  void onClose() {
    if (isGoogleMapControllerInitialized.isCompleted) {
      googleMapController.clear();
    }
    focusSearchBox.dispose();
    debouncer.dispose();
    super.onClose();
  }

  static HomeScreenController? get homeScreenController {
    try {
      return Get.find<HomeScreenController>();
    } catch (e) {
      log(e.toString());
      return null;
    }
  }
}
