import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/extensions/datetime.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class NearbyService {
  String id;
  String uid;
  String name;
  String image;
  String description;
  bool status;
  bool isDeleted;
  DateTime createdAt;
  DateTime updatedAt;

  NearbyService({
    this.id = '',
    this.uid = '',
    this.name = '',
    this.image = '',
    this.description = '',
    this.status = false,
    this.isDeleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NearbyService.empty() => NearbyService(
        createdAt: AppConstants.defaultUnsetDateTime,
        updatedAt: AppConstants.defaultUnsetDateTime,
      );

  factory NearbyService.fromJson(Map<String, dynamic> json) => NearbyService(
        id: APIHelper.getSafeString(json['_id']),
        uid: APIHelper.getSafeString(json['uid']),
        name: APIHelper.getSafeString(json['name']),
        image: APIHelper.getSafeString(json['image']),
        description: APIHelper.getSafeString(json['description']),
        status: APIHelper.getSafeBool(json['status']),
        isDeleted: APIHelper.getSafeBool(json['is_deleted']),
        createdAt: APIHelper.getSafeDateTime(json['createdAt']),
        updatedAt: APIHelper.getSafeDateTime(json['updatedAt']),
      );

  Map<String, dynamic> toJson() => {
        '_id': id,
        'uid': uid,
        'name': name,
        'image': image,
        'description': description,
        'status': status,
        'is_deleted': isDeleted,
        'createdAt': createdAt.toServerDateTime(),
        'updatedAt': updatedAt.toServerDateTime(),
      };

  factory NearbyService.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? NearbyService.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : NearbyService.empty();
}
