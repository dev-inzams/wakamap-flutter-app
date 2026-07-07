import 'package:waka/utils/helpers/api_helper.dart';

class SignupResponse {
  String accessToken;

  SignupResponse({
    this.accessToken = '',
  });

  factory SignupResponse.fromJson(Map<String, dynamic> json) {
    return SignupResponse(
      accessToken: APIHelper.getSafeString(json['accessToken']),
    );
  }

  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
      };

  static SignupResponse getSafeObject(dynamic unsafeResponseValue) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? SignupResponse.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : SignupResponse();
}
