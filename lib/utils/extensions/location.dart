import 'package:location/location.dart';

extension LocationDataExtension on LocationData? {
  bool get isEmpty =>
      ((this == null) || (this?.latitude == null) || (this?.longitude == null));
  bool get isNotEmpty => isEmpty == false;
}
