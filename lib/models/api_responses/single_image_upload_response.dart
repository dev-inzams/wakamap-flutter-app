import 'package:waka/utils/helpers/api_helper.dart';

class SingleImageUploadResponse {
  String data;

  SingleImageUploadResponse({
    this.data = '',
  });

  factory SingleImageUploadResponse.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final directStringValue = APIHelper.getSafeString(rawData);

    return SingleImageUploadResponse(
      data: directStringValue.isNotEmpty
          ? directStringValue
          : APIHelper.getSafeString(json['url']),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': data,
      };

  static SingleImageUploadResponse getSafeObject(dynamic unsafeResponseValue) {
    if (unsafeResponseValue is String) {
      return SingleImageUploadResponse(data: unsafeResponseValue);
    }

    if (APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)) {
      return SingleImageUploadResponse.fromJson(
        unsafeResponseValue as Map<String, dynamic>,
      );
    }

    return SingleImageUploadResponse();
  }
}
