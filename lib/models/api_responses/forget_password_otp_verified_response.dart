import 'package:waka/utils/helpers/api_helper.dart';

class ForgetPasswordOtpVerifiedResponse {
  String email;
  String phone;
  String accessToken;

  ForgetPasswordOtpVerifiedResponse({
    this.email = '',
    this.phone = '',
    this.accessToken = '',
  });

  factory ForgetPasswordOtpVerifiedResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return ForgetPasswordOtpVerifiedResponse(
      email: APIHelper.getSafeString(json['email']),
      phone: APIHelper.getSafeString(json['phone']),
      accessToken: APIHelper.getSafeString(json['accessToken']),
    );
  }

  Map<String, dynamic> toJson() => {
        'email': email,
        'phone': phone,
        'accessToken': accessToken,
      };

  static ForgetPasswordOtpVerifiedResponse getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? ForgetPasswordOtpVerifiedResponse.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : ForgetPasswordOtpVerifiedResponse();
}
