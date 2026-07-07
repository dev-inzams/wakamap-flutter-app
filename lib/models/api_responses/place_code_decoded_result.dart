import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class PlaceCodeDecodedResult {
  double lat;
  double lng;
  String address;

  PlaceCodeDecodedResult({
    this.lat = AppConstants.unknownLatLngValue,
    this.lng = AppConstants.unknownLatLngValue,
    this.address = '',
  });

  factory PlaceCodeDecodedResult.fromJson(Map<String, dynamic> json) {
    return PlaceCodeDecodedResult(
      lat:
          APIHelper.getSafeDouble(json['lat'], AppConstants.unknownLatLngValue),
      lng:
          APIHelper.getSafeDouble(json['lng'], AppConstants.unknownLatLngValue),
      address: APIHelper.getSafeString(json['address']),
    );
  }

  Map<String, dynamic> toJson() => {
        'lat': lat,
        'lng': lng,
        'address': address,
      };
  factory PlaceCodeDecodedResult.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? PlaceCodeDecodedResult.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : PlaceCodeDecodedResult();
  bool get isEmpty =>
      lat == AppConstants.unknownLatLngValue ||
      lng == AppConstants.unknownLatLngValue;
}
