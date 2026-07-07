import 'package:waka/utils/helpers/api_helper.dart';

class OTPRequestResponse {
  String otp;
  String phone;
  String email;

  OTPRequestResponse({
    this.otp = '',
    this.phone = '',
    this.email = '',
  });

  factory OTPRequestResponse.fromJson(Map<String, dynamic> json) {
    return OTPRequestResponse(
      otp: APIHelper.getSafeString(json['otp']),
      email: APIHelper.getSafeString(json['email']),
      phone: APIHelper.getSafeString(json['phone']),
    );
  }

  Map<String, dynamic> toJson() => {
        'otp': otp,
        'email': email,
        'phone': phone,
      };

  static OTPRequestResponse getSafeObject(dynamic unsafeResponseValue) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? OTPRequestResponse.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : OTPRequestResponse();
}
