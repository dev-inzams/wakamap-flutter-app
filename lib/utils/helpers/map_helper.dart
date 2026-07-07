import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as loc;
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/ui/widgets/core_widgets/dialogs.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/helpers/map_branding_helper.dart';

class AppMapHelper {
  static bool _locationDisclosureShown = false;

  static LatLngBounds? boundsFromLatLngList(List<LatLng> list) {
    if (list.isEmpty) {
      return null;
    }
    double? x0, x1, y0, y1;
    for (LatLng latLng in list) {
      if (x0 == null || x1 == null || y0 == null || y1 == null) {
        x0 = x1 = latLng.latitude;
        y0 = y1 = latLng.longitude;
      } else {
        if (latLng.latitude > x1) x1 = latLng.latitude;
        if (latLng.latitude < x0) x0 = latLng.latitude;
        if (latLng.longitude > y1) y1 = latLng.longitude;
        if (latLng.longitude < y0) y0 = latLng.longitude;
      }
    }

    return LatLngBounds(
      northeast: LatLng(latitude: x1!, longitude: y1!),
      southwest: LatLng(latitude: x0!, longitude: y0!),
    );
  }

/*   static LatLngBounds? computeCentroid(List<LocationModel> points) {
    double latitude = 0;
    double longitude = 0;
    LocationModel eastMost = LocationModel(latitude: 0, longitude: -180);
    LocationModel westMost = LocationModel(latitude: 0, longitude: 180);
    LocationModel northMost = LocationModel(latitude: -180, longitude: 0);
    LocationModel southMost = LocationModel(latitude: 180, longitude: 0);

    for (LocationModel point in points) {
      if (point.longitude > eastMost.longitude) {
        eastMost = point;
      }
      if (point.longitude < westMost.longitude) {
        westMost = point;
      }
      if (point.latitude > northMost.latitude) {
        northMost = point;
      }
      if (point.latitude < southMost.latitude) {
        southMost = point;
      }
    }
    log('EastMost: ${eastMost.longitude}\nWestMost: ${westMost.longitude}\nNorthMost: ${northMost.latitude}\nSouthMost: ${southMost.latitude}');
    latitude = ((northMost.latitude + southMost.latitude) / 2);
    longitude = ((eastMost.longitude + westMost.longitude) / 2);
    log('Centroid:\nLatitude: $latitude  Longitude: $longitude');

    final bound = boundsFromLatLngList([
      LatLng(eastMost.latitude, eastMost.longitude),
      LatLng(westMost.latitude, westMost.longitude),
      LatLng(southMost.latitude, southMost.longitude),
      LatLng(northMost.latitude, northMost.longitude),
    ]);
    return bound;
  } */

  static List<LatLng> decodePolyline(String encoded) {
    List<LatLng> poly = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      poly.add(LatLng(latitude: lat / 1E5, longitude: lng / 1E5));
    }

    return poly;
  }

  static Future<loc.PermissionStatus> getLocationPermission() async {
    final location = AppSingleton.instance.location;
    return await location.hasPermission();
  }

  static Future<loc.PermissionStatus> _requestLocationPermission() async {
    final location = AppSingleton.instance.location;
    return await location.requestPermission();
  }

  static Future<bool> _showLocationDisclosureDialog() async {
    if (_locationDisclosureShown) {
      return true;
    }

    if (Get.context == null) {
      return true;
    }

    final response = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Location Access Notice'),
        content: const Text(
          'WakaMap uses your location to show your current position, nearby places, and turn-by-turn navigation while you use the app. '
          'WakaMap does not request background location access.',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Continue'),
          ),
        ],
      ),
      barrierDismissible: false,
    );

    final hasConsented = response == true;
    if (hasConsented) {
      _locationDisclosureShown = true;
    }
    return hasConsented;
  }

  static Future<bool> requestLocationPermissionStatus({
    bool showErrorDialog = true,
  }) async {
    final currentPermissionStatus = await getLocationPermission();
    if (currentPermissionStatus == loc.PermissionStatus.denied) {
      final canRequestPermission = await _showLocationDisclosureDialog();
      if (!canRequestPermission) {
        if (showErrorDialog) {
          AppDialog.showErrorDialog(
            titleText: 'Location Permission Required',
            messageText:
                'Location access is needed to use map and direction features in WakaMap.',
          );
        }
        return false;
      }

      final requestedPermissionStatus = await _requestLocationPermission();
      if (requestedPermissionStatus == loc.PermissionStatus.denied) {
        if (showErrorDialog) {
          AppDialog.showErrorDialog(
            titleText: 'Location Permission Denied',
            messageText:
                'This app needs access to your location to provide the best possible service. Please enable location permission in your device settings.',
          );
        }
        return false;
      }
      if (requestedPermissionStatus == loc.PermissionStatus.deniedForever) {
        if (showErrorDialog) {
          AppDialog.showErrorDialog(
            titleText: 'Location Permission Permanently Disabled',
            messageText:
                'Location permission is permanently disabled. Please enable it in your device settings to use this app\'s full functionality.',
          );
          return false;
        }
      }
    }
    return true;
  }

  static Future<bool> isLocationServiceStatusEnabled() async {
    final location = AppSingleton.instance.location;
    return await location.serviceEnabled();
  }

  static Future<bool> requestLocationService() async {
    final location = AppSingleton.instance.location;
    return await location.requestService();
  }

  static Future<bool> isLocationServiceEnabled({
    bool showErrorDialog = true,
  }) async {
    final isServiceEnabled = await isLocationServiceStatusEnabled();
    if (isServiceEnabled == false) {
      final isServiceRequested = await requestLocationService();
      if (isServiceRequested == false) {
        if (showErrorDialog) {
          AppDialog.showErrorDialog(
            titleText: 'Location Services Required',
            messageText:
                'This app requires location services to be enabled. Please enable location services in your device settings.',
          );
        }
        return false;
      }
    }
    return true;
  }

  static Future<loc.LocationData?> _getCurrentGPSLocation({
    bool showErrorDialog = true,
  }) async {
    try {
      final location = AppSingleton.instance.location;
      final isPermitted = await requestLocationPermissionStatus(
        showErrorDialog: showErrorDialog,
      );
      if (isPermitted == false) {
        return null;
      }
      final isServiceEnabled =
          await isLocationServiceEnabled(showErrorDialog: showErrorDialog);
      if (isServiceEnabled == false) {
        return null;
      }
      return await location.getLocation();
    } catch (e) {
      return null;
    }
  }

  static Future<loc.LocationData?> getCurrentLocation({
    bool showErrorDialog = true,
  }) async {
    try {
      final currentLocation =
          await _getCurrentGPSLocation(showErrorDialog: showErrorDialog);
      if ((currentLocation == null) ||
          (currentLocation.latitude == null) ||
          (currentLocation.longitude == null)) {
        return currentLocation;
      }
      final currentLocationPosition = LocationPosition(
        lat: currentLocation.latitude!,
        lng: currentLocation.longitude!,
      );
      AppSingleton.instance.lastCurrentLocation = currentLocationPosition;
      final localStorageService = Get.find<AppLocalStorageService>();
      await localStorageService
          .saveLastCurrentLocation(currentLocationPosition);
      return currentLocation;
    } catch (e) {
      return null;
    }
  }

  static Future<LocationPosition> getCurrentLocationPosition({
    bool showErrorDialog = true,
  }) async {
    try {
      final currentLocation =
          await _getCurrentGPSLocation(showErrorDialog: showErrorDialog);
      if ((currentLocation == null) ||
          (currentLocation.latitude == null) ||
          (currentLocation.longitude == null)) {
        return LocationPosition();
      }
      final currentLocationPosition = LocationPosition(
        lat: currentLocation.latitude!,
        lng: currentLocation.longitude!,
      );
      AppSingleton.instance.lastCurrentLocation = currentLocationPosition;
      final localStorageService = Get.find<AppLocalStorageService>();
      await localStorageService
          .saveLastCurrentLocation(currentLocationPosition);
      return currentLocationPosition;
    } catch (e) {
      return LocationPosition();
    }
  }

  static LatLngBounds? computeCentroid(List<LocationPosition> points) {
    double lat = 0;
    double lng = 0;
    LocationPosition eastMost = LocationPosition(lat: 0, lng: -180);
    LocationPosition westMost = LocationPosition(lat: 0, lng: 180);
    LocationPosition northMost = LocationPosition(lat: -180, lng: 0);
    LocationPosition southMost = LocationPosition(lat: 180, lng: 0);

    for (LocationPosition point in points) {
      if (point.lng > eastMost.lng) {
        eastMost = point;
      }
      if (point.lng < westMost.lng) {
        westMost = point;
      }
      if (point.lat > northMost.lat) {
        northMost = point;
      }
      if (point.lat < southMost.lat) {
        southMost = point;
      }
    }
    log('EastMost: ${eastMost.lng}\nWestMost: ${westMost.lng}\nNorthMost: ${northMost.lat}\nSouthMost: ${southMost.lat}');
    lat = ((northMost.lat + southMost.lat) / 2);
    lng = ((eastMost.lng + westMost.lng) / 2);
    log('Centroid:\nLatitude: $lat  lng: $lng');

    final bound = AppMapHelper.boundsFromLatLngList([
      LatLng(latitude: eastMost.lat, longitude: eastMost.lng),
      LatLng(latitude: westMost.lat, longitude: westMost.lng),
      LatLng(latitude: southMost.lat, longitude: southMost.lng),
      LatLng(latitude: northMost.lat, longitude: northMost.lng),
    ]);
    return bound;
  }

  static Polyline generateAppPolyline({
    required String polylineId,
    List<LatLng> points = const <LatLng>[],
  }) =>
      Polyline(
        polylineId: polylineId,
        options: PolylineOptions(
          geodesic: true,
          strokeJointType: StrokeJointType.round,
          strokeColor: AppMapBrandingHelper.routePrimaryColor,
          strokeWidth: 7,
          points: points,
        ),
      );
}
