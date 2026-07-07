import 'package:country_code_picker/country_code_picker.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:waka/utils/constants/app_secrets.dart';

class AppConstants {
  static const String appLiveBaseURL = String.fromEnvironment(
    'APP_LIVE_BASE_URL',
    defaultValue: 'https://wakamap.com',
  ); // Live production server
  static const String appLocalhostBaseURL = String.fromEnvironment(
    'APP_DEV_BASE_URL',
    defaultValue: 'http://127.0.0.1:8080',
  ); // Live dev server
  static const bool isTestOnLocalhost = bool.fromEnvironment(
    'USE_DEV_API',
    defaultValue: false,
  );
  static const String appBaseURL =
      isTestOnLocalhost ? appLocalhostBaseURL : appLiveBaseURL;
  static const String apiVersionCode = 'v1';
  static const String googleMapBaseURL = 'https://maps.googleapis.com';

  static Uri placeCodeShareUri(String placeCode) {
    final baseUri = Uri.parse(appLiveBaseURL);
    return baseUri.replace(
      pathSegments: [
        ...baseUri.pathSegments.where((segment) => segment.isNotEmpty),
        'connect',
        placeCode,
      ],
      query: null,
      fragment: null,
    );
  }

  static const String googleAPIKey = AppSecrets.googleAPIKey;

  static const String genderMale = 'male';
  static const String genderFemale = 'female';
  static const String genderOther = 'other';

  static const String otpVerificationTypeEmail = 'email';
  static const String otpVerificationTypePhone = 'phone';

  static const String apiContentTypeJSON = 'application/json';
  static const String apiContentTypeFormData = 'multipart/form-data';
  static const String jpgFileContentType = 'image/jpeg';
  static const String apiContentTypeFormURLEncoded =
      'application/x-www-form-urlencoded';

  static const String apiDateTimeFormatValue =
      'yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'';
  static final apiDateTimeFormat =
      DateFormat(AppConstants.apiDateTimeFormatValue);

  static const int defaultUnsetDateTimeYear = 1800;
  static final DateTime defaultUnsetDateTime =
      DateTime(AppConstants.defaultUnsetDateTimeYear);
  static const String defaultCountryShortCode = 'NG';
  static final CountryCode defaultCountryCode =
      CountryCode.fromCountryCode(defaultCountryShortCode);
  static const String notificationChannelID = 'waka';
  static const String notificationChannelName = 'Waka';
  static const String notificationChannelDescription =
      'Waka notification channel';
  static const String notificationChannelTicker = 'waka_notification_ticker';

  static const double defaultMapZoomLevel = 12.4746;

  static const double unknownLatLngValue = -999;
  static const LatLng defaultMapLatLng = LatLng(
    latitude: 6.332799,
    longitude: 5.622652,
  ); // Coordinate of Benin city (Nigerial) country center Kings square

  static const CameraPosition defaultMapCameraPosition = CameraPosition(
    target: defaultMapLatLng,
    zoom: defaultMapZoomLevel,
  );

  static const double unknownLatLongValue = -999;

  static NumberFormat appNumberFormat = NumberFormat.currency(locale: 'en_NG');
}
