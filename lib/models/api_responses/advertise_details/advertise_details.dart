import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class AdvertiseDetails {
  String id;
  String uid;
  List<String> bannerImages;
  String couponCode;
  BusinessProfile businessProfile;

  AdvertiseDetails({
    this.id = '',
    this.uid = '',
    this.bannerImages = const [],
    this.couponCode = '',
    required this.businessProfile,
  });

  factory AdvertiseDetails.empty() =>
      AdvertiseDetails(businessProfile: BusinessProfile.empty());

  factory AdvertiseDetails.fromJson(Map<String, dynamic> json) {
    return AdvertiseDetails(
      id: APIHelper.getSafeString(json['_id']),
      uid: APIHelper.getSafeString(json['uid']),
      bannerImages: APIHelper.getSafeList(json['banner_images'])
          .map(
            (e) => APIHelper.getSafeString(e),
          )
          .toList(),
      couponCode: APIHelper.getSafeString(json['coupon_code']),
      businessProfile: BusinessProfile.getSafeObject(json['business_profile']),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'uid': uid,
        'banner_images': bannerImages,
        'coupon_code': couponCode,
        'business_profile': businessProfile.toJson(),
      };
  factory AdvertiseDetails.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? AdvertiseDetails.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : AdvertiseDetails.empty();
}

class BusinessProfile {
  String id;
  String name;
  String description;
  String address;
  LocationPosition position;

  BusinessProfile({
    this.id = '',
    this.name = '',
    this.description = '',
    this.address = '',
    required this.position,
  });
  factory BusinessProfile.empty() =>
      BusinessProfile(position: LocationPosition());

  factory BusinessProfile.fromJson(Map<String, dynamic> json) {
    return BusinessProfile(
      id: APIHelper.getSafeString(json['_id']),
      name: APIHelper.getSafeString(json['name']),
      description: APIHelper.getSafeString(json['description']),
      address: APIHelper.getSafeString(json['address']),
      position: LocationPosition.getSafeObject(json['position']),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
        'description': description,
        'address': address,
        'position': position.toJson(),
      };
  factory BusinessProfile.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? BusinessProfile.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : BusinessProfile.empty();
}
