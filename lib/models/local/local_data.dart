import 'package:waka/models/local/nearby_service_short_details.dart';

class AppLocalData {
  static List<NearbyServiceShortDetails> nearbyServiceKeywords = [
    NearbyServiceShortDetails(
      typeName: 'restaurant',
      viewableName: 'Restaurant',
    ),
    NearbyServiceShortDetails(typeName: 'store', viewableName: 'Store'),
    NearbyServiceShortDetails(typeName: 'hospital', viewableName: 'Hospital'),
    NearbyServiceShortDetails(typeName: 'cafe', viewableName: 'Cafe'),
    NearbyServiceShortDetails(typeName: 'atm', viewableName: 'ATM'),
    NearbyServiceShortDetails(typeName: 'museum', viewableName: 'Museum'),
    NearbyServiceShortDetails(typeName: 'park', viewableName: 'Park'),
    NearbyServiceShortDetails(typeName: 'police', viewableName: 'Police'),
  ];
}
