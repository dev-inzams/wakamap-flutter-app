import 'dart:async';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
import 'package:location/location.dart' as loc;
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/screen_parameters/turn_by_turn_map_navigation_screen_parameter.dart';
import 'package:waka/ui/screens/home_navigator/home_navigator_screen_controller.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/extensions/location.dart';
import 'package:waka/utils/google_api_repo.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/map_branding_helper.dart';
import 'package:waka/utils/helpers/map_helper.dart';

class TurnByTurnMapNavigationScreenController extends GetxController {
  final homeNavScreenController = Get.find<HomeNavigatorScreenController>();
  StreamSubscription<loc.LocationData>? locationChangeStream;
  Completer<bool> isGoogleMapControllerInitialized = Completer<bool>();
  // PlaceCodeDecodedResult decodedResult = PlaceCodeDecodedResult();
  LocationPosition destinationPosition = LocationPosition();
  String destinationPlaceName = '';
  late GoogleNavigationViewController googleMapController;
  final connectMapMarkerID = 'connect_location';
  final myMapMarkerID = 'my_current_location';
  final nearestSuggestionLocationMapMarkerID = 'nearest_suggestion_location';
  Set<Marker> mapMarkers = {};
  final Set<Polyline> mapPolyLines = {};
  final routePolylineID = 'route_polyline';
  PersistentBottomSheetController? centerLocationBottomSheetController;
  StreamSubscription<NavInfoEvent>? navInfoSubscription;
  StreamSubscription<RoadSnappedLocationUpdatedEvent>? locationUpdateListener;
  bool _isLocationLoading = false;
  bool get isLocationLoading => _isLocationLoading;
  set isLocationLoading(bool value) {
    _isLocationLoading = value;
    update();
  }

  bool _navigationRunning = false;
  bool get navigationRunning => _navigationRunning;
  set navigationRunning(bool value) {
    _navigationRunning = value;
    update();
  }

  String _navigationStateLabel = 'Preparing route';
  String get navigationStateLabel => _navigationStateLabel;

  String _etaText = '--';
  String get etaText => _etaText;

  String _distanceText = '--';
  String get distanceText => _distanceText;

  String _nextInstruction = 'Fetching route instruction...';
  String get nextInstruction => _nextInstruction;

  String get destinationTitle {
    final safeName = destinationPlaceName.trim();
    if (safeName.isNotEmpty) {
      return safeName;
    }
    return 'Selected destination';
  }

  LocationPosition get lastCurrentLocation =>
      AppSingleton.instance.lastCurrentLocation;
  set lastCurrentLocation(LocationPosition value) {
    AppSingleton.instance.lastCurrentLocation = value;
  }

  void _showMessage(String message) {
    AppHelper.showSnackBar(message);
  }

  void _hideMessage() {}

  Future<void> startNavigation() async {
    try {
      _showMessage('Starting navigation.');
      if (!await GoogleMapsNavigator.areTermsAccepted()) {
        await GoogleMapsNavigator.showTermsAndConditionsDialog(
          'Waka',
          'Oduwa Waka',
        );
      }

      await GoogleMapsNavigator.initializeNavigationSession();
      await _setupListeners();

      _startLocationTracking();

      /// Simulate location.
/*       await GoogleMapsNavigator.simulator.setUserLocation(
        LatLng(
          latitude: lastCurrentLocation.lat,
          longitude: lastCurrentLocation.lng,
        ),
      ); */
      // await GoogleMapsNavigator.enableTurnByTurnNavigationEvents(100);
      googleMapController.setMyLocationEnabled(true);

      final Destinations msg = Destinations(
        waypoints: <NavigationWaypoint>[
          NavigationWaypoint.withLatLngTarget(
            title: destinationPlaceName,
            target: LatLng(
              latitude: destinationPosition.lat,
              longitude: destinationPosition.lng,
            ),
          ),
        ],
        displayOptions: NavigationDisplayOptions(showDestinationMarkers: true),
      );

      final NavigationRouteStatus status =
          await GoogleMapsNavigator.setDestinations(msg);

      if (status == NavigationRouteStatus.statusOk) {
        await GoogleMapsNavigator.startGuidance();
        // await GoogleMapsNavigator.simulator .simulateLocationsAlongExistingRoute();
        await googleMapController.followMyLocation(CameraPerspective.tilted);

        _hideMessage();
        navigationRunning = true;
        update();
      } else {
        _showMessage('Starting navigation failed.');
      }
    } catch (e) {
      log(e.toString());
      _showMessage('Failed to navigation');
    }
  }

  void _onNavInfoEvent(
    NavInfoEvent event,
  ) {
    final navInfo = event.navInfo;
    _navigationStateLabel = _formatNavState(navInfo.navState);
    _distanceText = _formatDistanceMeters(
      navInfo.distanceToFinalDestinationMeters ??
          navInfo.distanceToNextDestinationMeters,
    );
    _etaText = _formatDurationSeconds(
      navInfo.timeToFinalDestinationSeconds ??
          navInfo.timeToNextDestinationSeconds,
    );
    final currentStepInstruction = navInfo.currentStep?.fullInstructions ?? '';
    final fallbackInstruction = navInfo.remainingSteps.isNotEmpty
        ? navInfo.remainingSteps.first.fullInstructions
        : '';
    final rawInstruction = currentStepInstruction.trim().isNotEmpty
        ? currentStepInstruction
        : fallbackInstruction;
    _nextInstruction = _sanitizeInstruction(rawInstruction);
    update();
  }

  Future<void> _setupListeners() async {
    // Clear old listeners to make sure we subscribe to each event only once.
    _clearListeners();

    // Initialize the Turn-by-turn nav info listener with max number of steps
    // to preview.
    navInfoSubscription = GoogleMapsNavigator.setNavInfoListener(
      _onNavInfoEvent,
      numNextStepsToPreview: 100,
    );
    locationUpdateListener =
        await GoogleMapsNavigator.setRoadSnappedLocationUpdatedListener(
      (onRoadSnappedLocationUpdatedEvent) {
        log(onRoadSnappedLocationUpdatedEvent.location.toString());
      },
    );
  }

  Future<void> _stopNavigation() async {
    _clearListeners();
    if (navigationRunning) {
      await GoogleMapsNavigator.cleanup();

      navigationRunning = false;
    }
  }

  Future<void> stopNavigationAndCloseScreen() async {
    await _stopNavigation();
    if (Get.isOverlaysClosed) {
      Get.back();
    }
  }

  Future<void> recenterCameraToMyLocation() async {
    if (kIsWeb) {
      return;
    }
    if (!isGoogleMapControllerInitialized.isCompleted) {
      return;
    }
    await googleMapController.followMyLocation(CameraPerspective.tilted);
  }

  Future<void> toggleNavigationPanels() async {
    if (kIsWeb || !navigationRunning) {
      return;
    }
    final isHeaderEnabled =
        await googleMapController.isNavigationHeaderEnabled();
    final isFooterEnabled =
        await googleMapController.isNavigationFooterEnabled();
    await googleMapController.setNavigationHeaderEnabled(!isHeaderEnabled);
    await googleMapController.setNavigationFooterEnabled(!isFooterEnabled);
  }

  void _clearListeners() {
    navInfoSubscription?.cancel();
    navInfoSubscription = null;
    locationUpdateListener?.cancel();
    locationUpdateListener = null;
  }

  void onGoogleMapCreated(GoogleNavigationViewController mapController) {
    isGoogleMapControllerInitialized.complete(true);
    googleMapController = mapController;
    unawaited(AppMapBrandingHelper.applyMapStyle(googleMapController));
    startNavigation();

/*     if (decodedResult.isEmpty) {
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
    ); */
  }

  void openGoogleMapNavigation() {
/*     AppHelper.openGoogleMapNavigation(
      origin: lastCurrentLocation,
      destination:
          LocationPosition(lat: decodedResult.lat, lng: decodedResult.lng),
    ); */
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

  Future<void> _startLocationTracking() async {
    if (locationChangeStream == null) {
      // final location = await AppSingleton.instance.location.getLocation();

      // await AppSingleton.instance.location.changeSettings(distanceFilter: 100);
      locationChangeStream =
          AppSingleton.instance.location.onLocationChanged.listen(
        (event) {
          log(event.toString());
        },
      );
      locationChangeStream?.onData(
        (data) {
          // GoogleMapsNavigator.simulator.setUserLocation();
          log(data.toString());
        },
      );
    }
  }

  String _sanitizeInstruction(String text) {
    final safeText = text
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (safeText.isNotEmpty) {
      return safeText;
    }
    return 'Keep following the highlighted route';
  }

  String _formatDurationSeconds(int? seconds) {
    if (seconds == null || seconds < 0) {
      return '--';
    }
    if (seconds < 60) {
      return '${seconds}s';
    }
    final duration = Duration(seconds: seconds);
    if (duration.inHours >= 1) {
      final hours = duration.inHours;
      final minutes = duration.inMinutes.remainder(60);
      return minutes == 0 ? '${hours}h' : '${hours}h ${minutes}m';
    }
    return '${duration.inMinutes}m';
  }

  String _formatDistanceMeters(int? meters) {
    if (meters == null || meters < 0) {
      return '--';
    }
    if (meters < 1000) {
      return '${meters}m';
    }
    final km = meters / 1000;
    return '${km.toStringAsFixed(km >= 10 ? 0 : 1)} km';
  }

  String _formatNavState(NavState navState) {
    return switch (navState) {
      NavState.enroute => 'En route',
      NavState.rerouting => 'Rerouting',
      NavState.stopped => 'Navigation stopped',
      NavState.unknown => 'Preparing route',
    };
  }

  Future<void> _disposeLocationTracking() async {
    await locationChangeStream?.cancel();
    locationChangeStream = null;
  }

  void _getScreenParameter() {
    final argument = Get.arguments;
    if (argument is TurnByTurnMapNavigationScreenParameter) {
      destinationPosition = argument.destinationPosition;
      destinationPlaceName = argument.destinationPlaceName;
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
    _stopNavigation();
    _disposeLocationTracking();
    super.onClose();
  }
}
