import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/utils/helpers/helper.dart';

class GoogleNearbyPlaces {
  List<dynamic> htmlAttributions;
  List<GoogleNearbyPlaceResult> results;
  String status;
  String errorMessage;

  GoogleNearbyPlaces({
    this.htmlAttributions = const [],
    this.results = const [],
    this.status = '',
    this.errorMessage = '',
  });

  factory GoogleNearbyPlaces.fromJson(Map<String, dynamic> json) {
    return GoogleNearbyPlaces(
      htmlAttributions: APIHelper.getSafeList(json['html_attributions']),
      results: APIHelper.getSafeList(json['results'])
          .map((e) => GoogleNearbyPlaceResult.getSafeObject(e))
          .toList(),
      status: APIHelper.getSafeString(json['status']),
      errorMessage: APIHelper.getSafeString(json['error_message']),
    );
  }

  Map<String, dynamic> toJson() => {
        'html_attributions': htmlAttributions,
        'results': results.map((e) => e.toJson()).toList(),
        'status': status,
        'error_message': errorMessage,
      };
  factory GoogleNearbyPlaces.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? GoogleNearbyPlaces.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : GoogleNearbyPlaces();
}

class GoogleNearbyPlaceResult {
  String businessStatus;
  GoogleNearbyPlaceResultGeometry geometry;
  String icon;
  String iconBackgroundColor;
  String iconMaskBaseUri;
  String name;
  GoogleNearbyPlaceResultOpeningHours openingHours;
  List<GoogleNearbyPlaceResultPhoto> photos;
  String placeId;
  GoogleNearbyPlaceResultPlusCode plusCode;
  double rating;
  String reference;
  String scope;
  List<String> types;
  int userRatingsTotal;
  String vicinity;
  bool permanentlyClosed;
  int priceLevel;

  GoogleNearbyPlaceResult({
    this.businessStatus = '',
    required this.geometry,
    this.icon = '',
    this.iconBackgroundColor = '',
    this.iconMaskBaseUri = '',
    this.name = '',
    required this.openingHours,
    this.photos = const [],
    this.placeId = '',
    required this.plusCode,
    this.rating = 0,
    this.reference = '',
    this.scope = '',
    this.types = const [],
    this.userRatingsTotal = 0,
    this.vicinity = '',
    this.permanentlyClosed = false,
    this.priceLevel = 0,
  });
  factory GoogleNearbyPlaceResult.empty() => GoogleNearbyPlaceResult(
        geometry: GoogleNearbyPlaceResultGeometry.empty(),
        openingHours: GoogleNearbyPlaceResultOpeningHours(),
        plusCode: GoogleNearbyPlaceResultPlusCode(),
      );

  factory GoogleNearbyPlaceResult.fromJson(Map<String, dynamic> json) =>
      GoogleNearbyPlaceResult(
        businessStatus: APIHelper.getSafeString(json['business_status']),
        geometry:
            GoogleNearbyPlaceResultGeometry.getSafeObject(json['geometry']),
        icon: APIHelper.getSafeString(json['icon']),
        iconBackgroundColor:
            APIHelper.getSafeString(json['icon_background_color']),
        iconMaskBaseUri: APIHelper.getSafeString(json['icon_mask_base_uri']),
        name: APIHelper.getSafeString(json['name']),
        openingHours: GoogleNearbyPlaceResultOpeningHours.getSafeObject(
          json['opening_hours'],
        ),
        photos: APIHelper.getSafeList(json['photos'])
            .map((e) => GoogleNearbyPlaceResultPhoto.getSafeObject(e))
            .toList(),
        placeId: APIHelper.getSafeString(json['place_id']),
        plusCode:
            GoogleNearbyPlaceResultPlusCode.getSafeObject(json['plus_code']),
        rating: APIHelper.getSafeDouble(json['rating'], 0),
        reference: APIHelper.getSafeString(json['reference']),
        scope: APIHelper.getSafeString(json['scope']),
        types: APIHelper.getSafeList(json['types'])
            .map(
              (e) => APIHelper.getSafeString(e),
            )
            .toList(),
        userRatingsTotal: APIHelper.getSafeInt(json['user_ratings_total'], 0),
        vicinity: APIHelper.getSafeString(json['vicinity']),
        permanentlyClosed: APIHelper.getSafeBool(json['permanently_closed']),
        priceLevel: APIHelper.getSafeInt(json['price_level'], 0),
      );

  Map<String, dynamic> toJson() => {
        'business_status': businessStatus,
        'geometry': geometry.toJson(),
        'icon': icon,
        'icon_background_color': iconBackgroundColor,
        'icon_mask_base_uri': iconMaskBaseUri,
        'name': name,
        'opening_hours': openingHours.toJson(),
        'photos': photos.map((e) => e.toJson()).toList(),
        'place_id': placeId,
        'plus_code': plusCode.toJson(),
        'rating': rating,
        'reference': reference,
        'scope': scope,
        'types': types,
        'user_ratings_total': userRatingsTotal,
        'vicinity': vicinity,
        'permanently_closed': permanentlyClosed,
        'price_level': priceLevel,
      };

  factory GoogleNearbyPlaceResult.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? GoogleNearbyPlaceResult.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : GoogleNearbyPlaceResult.empty();
}

class GoogleNearbyPlaceResultGeometry {
  LocationPosition location;
  GoogleNearbyPlaceResultViewport viewport;

  GoogleNearbyPlaceResultGeometry({
    required this.location,
    required this.viewport,
  });
  factory GoogleNearbyPlaceResultGeometry.empty() =>
      GoogleNearbyPlaceResultGeometry(
        location: LocationPosition(),
        viewport: GoogleNearbyPlaceResultViewport.empty(),
      );

  factory GoogleNearbyPlaceResultGeometry.fromJson(Map<String, dynamic> json) =>
      GoogleNearbyPlaceResultGeometry(
        location: LocationPosition.getSafeObject(json['location']),
        viewport:
            GoogleNearbyPlaceResultViewport.getSafeObject(json['viewport']),
      );

  Map<String, dynamic> toJson() => {
        'location': location.toJson(),
        'viewport': viewport.toJson(),
      };

  factory GoogleNearbyPlaceResultGeometry.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? GoogleNearbyPlaceResultGeometry.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : GoogleNearbyPlaceResultGeometry.empty();
}

class GoogleNearbyPlaceResultViewport {
  LocationPosition northeast;
  LocationPosition southwest;

  GoogleNearbyPlaceResultViewport({
    required this.northeast,
    required this.southwest,
  });
  factory GoogleNearbyPlaceResultViewport.empty() =>
      GoogleNearbyPlaceResultViewport(
        northeast: LocationPosition(),
        southwest: LocationPosition(),
      );

  factory GoogleNearbyPlaceResultViewport.fromJson(Map<String, dynamic> json) =>
      GoogleNearbyPlaceResultViewport(
        northeast: LocationPosition.getSafeObject(json['northeast']),
        southwest: LocationPosition.getSafeObject(json['southwest']),
      );

  Map<String, dynamic> toJson() => {
        'northeast': northeast.toJson(),
        'southwest': southwest.toJson(),
      };

  factory GoogleNearbyPlaceResultViewport.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? GoogleNearbyPlaceResultViewport.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : GoogleNearbyPlaceResultViewport.empty();
}

class GoogleNearbyPlaceResultOpeningHours {
  bool openNow;

  GoogleNearbyPlaceResultOpeningHours({this.openNow = false});

  factory GoogleNearbyPlaceResultOpeningHours.fromJson(
    Map<String, dynamic> json,
  ) =>
      GoogleNearbyPlaceResultOpeningHours(
        openNow: APIHelper.getSafeBool(json['open_now']),
      );

  Map<String, dynamic> toJson() => {
        'open_now': openNow,
      };
  factory GoogleNearbyPlaceResultOpeningHours.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? GoogleNearbyPlaceResultOpeningHours.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : GoogleNearbyPlaceResultOpeningHours();
}

class GoogleNearbyPlaceResultPhoto {
  int height;
  List<String> htmlAttributions;
  String photoReference;
  int width;

  GoogleNearbyPlaceResultPhoto({
    this.height = 0,
    this.htmlAttributions = const [],
    this.photoReference = '',
    this.width = 0,
  });

  factory GoogleNearbyPlaceResultPhoto.fromJson(Map<String, dynamic> json) =>
      GoogleNearbyPlaceResultPhoto(
        height: APIHelper.getSafeInt(json['height'], 0),
        htmlAttributions: APIHelper.getSafeList(json['html_attributions'])
            .map(
              (e) => APIHelper.getSafeString(json[e]),
            )
            .toList(),
        photoReference: APIHelper.getSafeString(json['photo_reference']),
        width: APIHelper.getSafeInt(json['width'], 0),
      );

  Map<String, dynamic> toJson() => {
        'height': height,
        'html_attributions': htmlAttributions,
        'photo_reference': photoReference,
        'width': width,
      };

  factory GoogleNearbyPlaceResultPhoto.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? GoogleNearbyPlaceResultPhoto.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : GoogleNearbyPlaceResultPhoto();

  String getPhotoUrl() => AppHelper.getGooglePlacePhotoURL(
        photoReferenceID: photoReference,
        maxWidth: (width / 2) < 100 ? width : (width / 2).toInt(),
      );
}

class GoogleNearbyPlaceResultPlusCode {
  String compoundCode;
  String globalCode;

  GoogleNearbyPlaceResultPlusCode({
    this.compoundCode = '',
    this.globalCode = '',
  });

  factory GoogleNearbyPlaceResultPlusCode.fromJson(Map<String, dynamic> json) =>
      GoogleNearbyPlaceResultPlusCode(
        compoundCode: APIHelper.getSafeString(json['compound_code']),
        globalCode: APIHelper.getSafeString(json['global_code']),
      );

  Map<String, dynamic> toJson() => {
        'compound_code': compoundCode,
        'global_code': globalCode,
      };
  factory GoogleNearbyPlaceResultPlusCode.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? GoogleNearbyPlaceResultPlusCode.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : GoogleNearbyPlaceResultPlusCode();
}
