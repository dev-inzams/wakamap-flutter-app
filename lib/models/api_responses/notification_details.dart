import 'package:waka/utils/helpers/api_helper.dart';

class AppNotificationDetails {
  String id;
  String title;
  String message;
  bool isRead;

  AppNotificationDetails({
    this.id = '',
    this.title = '',
    this.message = '',
    this.isRead = false,
  });

  factory AppNotificationDetails.fromJson(Map<String, dynamic> json) {
    return AppNotificationDetails(
      id: APIHelper.getSafeString(json['_id']),
      title: APIHelper.getSafeString(json['title']),
      message: APIHelper.getSafeString(json['message']),
      isRead: APIHelper.getSafeBool(json['is_read']),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'title': title,
        'message': message,
        'is_read': isRead,
      };

  factory AppNotificationDetails.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? AppNotificationDetails.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : AppNotificationDetails();
}
