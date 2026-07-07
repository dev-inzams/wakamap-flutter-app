import 'package:waka/utils/constants/constants.dart';

enum OtpVerificationType {
  email(AppConstants.otpVerificationTypeEmail, 'Email'),
  phone(AppConstants.otpVerificationTypePhone, 'Phone'),
  unknown('unknown', 'Unknown');

  final String value;
  final String viewableText;
  const OtpVerificationType(this.value, this.viewableText);

  static OtpVerificationType get defaultValue => OtpVerificationType.unknown;

  factory OtpVerificationType.fromString(String value) {
    final Map<String, OtpVerificationType> stringToEnumMap = {
      OtpVerificationType.email.value: OtpVerificationType.email,
      OtpVerificationType.phone.value: OtpVerificationType.phone,
      OtpVerificationType.unknown.value: OtpVerificationType.unknown,
    };
    return stringToEnumMap[value] ?? OtpVerificationType.defaultValue;
  }
}
