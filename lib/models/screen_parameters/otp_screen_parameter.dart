import 'package:waka/models/enums/otp_intent.dart';
import 'package:waka/models/local/forget_password_details.dart';
import 'package:waka/models/local/signup_details.dart';

class OtpScreenParameter {
  final OtpIntent intent;
  final SignupDetails signUpDetails;
  final ForgetPasswordDetails forgetPasswordDetails;
  OtpScreenParameter({
    required this.intent,
    required this.signUpDetails,
    required this.forgetPasswordDetails,
  });
  factory OtpScreenParameter.empty() => OtpScreenParameter(
        intent: OtpIntent.unknown,
        signUpDetails: SignupDetails(),
        forgetPasswordDetails: ForgetPasswordDetails(),
      );
}
