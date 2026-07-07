import 'package:waka/models/enums/otp_verification_type.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class SettingsDetails {
  String id;
  String address;
  String currencyCode;
  String currencySymbol;
  String description;
  String email;
  String footer;
  String logo;
  String otpVerificationType;
  String phone;
  String siteName;

  SettingsDetails({
    this.id = '',
    this.address = '',
    this.currencyCode = '',
    this.currencySymbol = '',
    this.description = '',
    this.email = '',
    this.footer = '',
    this.logo = '',
    this.otpVerificationType = '',
    this.phone = '',
    this.siteName = '',
  });

  factory SettingsDetails.fromJson(Map<String, dynamic> json) {
    return SettingsDetails(
      id: APIHelper.getSafeString(json['_id']),
      address: APIHelper.getSafeString(json['address']),
      currencyCode: APIHelper.getSafeString(json['currency_code']),
      currencySymbol: APIHelper.getSafeString(json['currency_symbol']),
      description: APIHelper.getSafeString(json['description']),
      email: APIHelper.getSafeString(json['email']),
      footer: APIHelper.getSafeString(json['footer']),
      logo: APIHelper.getSafeString(json['logo']),
      otpVerificationType:
          APIHelper.getSafeString(json['otp_verification_type']),
      phone: APIHelper.getSafeString(json['phone']),
      siteName: APIHelper.getSafeString(json['site_name']),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'address': address,
        'currency_code': currencyCode,
        'currency_symbol': currencySymbol,
        'description': description,
        'email': email,
        'footer': footer,
        'logo': logo,
        'otp_verification_type': otpVerificationType,
        'phone': phone,
        'site_name': siteName,
      };
  factory SettingsDetails.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? SettingsDetails.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : SettingsDetails();

  OtpVerificationType get otpVerificationTypeAsEnum =>
      OtpVerificationType.fromString(otpVerificationType);

  bool get isEmpty => otpVerificationType.isEmpty;
  bool get isNotEmpty => isEmpty == false;
}
