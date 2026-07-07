import 'package:waka/models/enums/gender.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/extensions/datetime.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class ProfileDetails {
  String id;
  String name;
  String email;
  String phone;
  String role;
  bool isVerified;
  String status;
  DateTime createdAt;
  DateTime updatedAt;
  ProfileAddressDetails address;
  ProfileSocialLinksDetails socialLinks;
  String gender;
  String image;

  ProfileDetails({
    this.id = '',
    this.name = '',
    this.email = '',
    this.phone = '',
    this.role = '',
    this.isVerified = false,
    this.status = '',
    required this.createdAt,
    required this.updatedAt,
    required this.address,
    required this.socialLinks,
    this.gender = '',
    this.image = '',
  });

  factory ProfileDetails.empty() => ProfileDetails(
        address: ProfileAddressDetails(),
        socialLinks: ProfileSocialLinksDetails(),
        createdAt: AppConstants.defaultUnsetDateTime,
        updatedAt: AppConstants.defaultUnsetDateTime,
      );

  factory ProfileDetails.fromJson(Map<String, dynamic> json) {
    return ProfileDetails(
      id: APIHelper.getSafeString(json['_id']),
      name: APIHelper.getSafeString(json['name']),
      email: APIHelper.getSafeString(json['email']),
      phone: APIHelper.getSafeString(json['phone']),
      role: APIHelper.getSafeString(json['role']),
      isVerified: APIHelper.getSafeBool(json['is_verified']),
      status: APIHelper.getSafeString(json['status']),
      createdAt: APIHelper.getSafeDateTime(json['createdAt']),
      updatedAt: APIHelper.getSafeDateTime(json['updatedAt']),
      gender: APIHelper.getSafeString(json['gender']),
      image: _normalizeImageUrl(APIHelper.getSafeString(json['image'])),
      address: ProfileAddressDetails.getSafeObject(json['address']),
      socialLinks:
          ProfileSocialLinksDetails.getSafeObject(json['social_links']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'role': role,
        'is_verified': isVerified,
        'status': status,
        'createdAt': createdAt.toServerDateTime(),
        'updatedAt': updatedAt.toServerDateTime(),
        'gender': gender,
        'image': image,
        'address': address.toJson(),
        'social_links': socialLinks.toJson(),
      };

  static ProfileDetails getSafeObject(dynamic unsafeResponseValue) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? ProfileDetails.fromJson(unsafeResponseValue as Map<String, dynamic>)
          : ProfileDetails.empty();

  Gender get genderAsEnum => Gender.fromString(gender);
  bool get isEmpty => id.isEmpty;
  bool get isNotEmpty => isEmpty == false;

  static String _normalizeImageUrl(String rawImageUrl) {
    final imageUrl = rawImageUrl.trim();
    if (imageUrl.isEmpty ||
        imageUrl.startsWith('http://') ||
        imageUrl.startsWith('https://')) {
      return imageUrl;
    }

    final baseUrl = AppConstants.appBaseURL.replaceFirst(RegExp(r'/$'), '');
    final normalizedPath = imageUrl.startsWith('/')
        ? imageUrl
        : imageUrl.startsWith('storage/')
            ? '/$imageUrl'
            : '/$imageUrl';

    return '$baseUrl$normalizedPath';
  }
}

class ProfileAddressDetails {
  String present;
  String permanent;
  String zipCode;
  String city;
  String state;
  String country;

  ProfileAddressDetails({
    this.present = '',
    this.permanent = '',
    this.zipCode = '',
    this.city = '',
    this.state = '',
    this.country = '',
  });

  factory ProfileAddressDetails.fromJson(Map<String, dynamic> json) {
    return ProfileAddressDetails(
      present: APIHelper.getSafeString(json['present']),
      permanent: APIHelper.getSafeString(json['permanent']),
      zipCode: APIHelper.getSafeString(json['zip_code']),
      city: APIHelper.getSafeString(json['city']),
      state: APIHelper.getSafeString(json['state']),
      country: APIHelper.getSafeString(json['country']),
    );
  }

  Map<String, dynamic> toJson() => {
        'present': present,
        'permanent': permanent,
        'zip_code': zipCode,
        'city': city,
        'state': state,
        'country': country,
      };
  factory ProfileAddressDetails.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? ProfileAddressDetails.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : ProfileAddressDetails();
}

class ProfileSocialLinksDetails {
  String facebook;
  String twitter;
  String instagram;
  String linkedin;
  String youtube;

  ProfileSocialLinksDetails({
    this.facebook = '',
    this.twitter = '',
    this.instagram = '',
    this.linkedin = '',
    this.youtube = '',
  });

  factory ProfileSocialLinksDetails.fromJson(Map<String, dynamic> json) {
    return ProfileSocialLinksDetails(
      facebook: APIHelper.getSafeString(json['facebook']),
      twitter: APIHelper.getSafeString(json['twitter']),
      instagram: APIHelper.getSafeString(json['instagram']),
      linkedin: APIHelper.getSafeString(json['linkedin']),
      youtube: APIHelper.getSafeString(json['youtube']),
    );
  }

  Map<String, dynamic> toJson() => {
        'facebook': facebook,
        'twitter': twitter,
        'instagram': instagram,
        'linkedin': linkedin,
        'youtube': youtube,
      };
  factory ProfileSocialLinksDetails.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? ProfileSocialLinksDetails.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : ProfileSocialLinksDetails();
}
