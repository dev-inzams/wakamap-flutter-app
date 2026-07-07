import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/extensions/datetime.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';

class NearbyServiceDetails {
  String id;
  String uid;
  String name;
  NearbyServiceCategory category;
  double price;
  List<String> images;
  String description;
  NearbyServiceContacts contacts;
  String address;
  LocationPosition position;
  DateTime createdAt;
  DateTime updatedAt;

  NearbyServiceDetails({
    this.id = '',
    this.uid = '',
    this.name = '',
    required this.category,
    this.price = 0,
    this.images = const [],
    this.description = '',
    required this.contacts,
    this.address = '',
    required this.position,
    required this.createdAt,
    required this.updatedAt,
  });
  factory NearbyServiceDetails.empty() => NearbyServiceDetails(
        category: NearbyServiceCategory(),
        contacts: NearbyServiceContacts(),
        position: LocationPosition(),
        createdAt: AppConstants.defaultUnsetDateTime,
        updatedAt: AppConstants.defaultUnsetDateTime,
      );

  factory NearbyServiceDetails.fromJson(Map<String, dynamic> json) {
    return NearbyServiceDetails(
      id: APIHelper.getSafeString(json['_id']),
      uid: APIHelper.getSafeString(json['uid']),
      name: APIHelper.getSafeString(json['name']),
      category: NearbyServiceCategory.getSafeObject(json['category']),
      price: APIHelper.getSafeDouble(json['price']),
      images: APIHelper.getSafeList(json['images'])
          .map(
            (e) => APIHelper.getSafeString(e),
          )
          .toList(),
      description: APIHelper.getSafeString(json['description']),
      contacts: NearbyServiceContacts.getSafeObject(json['contacts']),
      address: APIHelper.getSafeString(json['address']),
      position: LocationPosition.getSafeObject(json['position']),
      createdAt: APIHelper.getSafeDateTime(json['createdAt']),
      updatedAt: APIHelper.getSafeDateTime(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'uid': uid,
        'name': name,
        'category': category.toJson(),
        'price': price,
        'images': images,
        'description': description,
        'contacts': contacts.toJson(),
        'address': address,
        'position': position.toJson(),
        'createdAt': createdAt.toServerDateTime(),
        'updatedAt': updatedAt.toServerDateTime(),
      };
  factory NearbyServiceDetails.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? NearbyServiceDetails.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : NearbyServiceDetails.empty();
}

class NearbyServiceCategory {
  String id;
  String name;

  NearbyServiceCategory({this.id = '', this.name = ''});

  factory NearbyServiceCategory.fromJson(Map<String, dynamic> json) =>
      NearbyServiceCategory(
        id: APIHelper.getSafeString(json['_id']),
        name: APIHelper.getSafeString(json['name']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'name': name,
      };
  factory NearbyServiceCategory.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? NearbyServiceCategory.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : NearbyServiceCategory();
}

class NearbyServiceContacts {
  String website;
  String email;
  String phone;

  NearbyServiceContacts({this.website = '', this.email = '', this.phone = ''});

  factory NearbyServiceContacts.fromJson(Map<String, dynamic> json) =>
      NearbyServiceContacts(
        website: APIHelper.getSafeString(json['website']),
        email: APIHelper.getSafeString(json['email']),
        phone: APIHelper.getSafeString(json['phone']),
      );

  Map<String, dynamic> toJson() => {
        'website': website,
        'email': email,
        'phone': phone,
      };
  factory NearbyServiceContacts.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? NearbyServiceContacts.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : NearbyServiceContacts();
}
