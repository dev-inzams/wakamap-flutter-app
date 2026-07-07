import 'package:waka/models/profile_details.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class LoginReponse {
  ProfileDetails user;
  String accessToken;
  String refreshToken;

  LoginReponse({
    required this.user,
    this.accessToken = '',
    this.refreshToken = '',
  });

  factory LoginReponse.empty() => LoginReponse(user: ProfileDetails.empty());

  factory LoginReponse.fromJson(Map<String, dynamic> json) {
    return LoginReponse(
      user: ProfileDetails.getSafeObject(json['user']),
      accessToken: APIHelper.getSafeString(json['accessToken']),
      refreshToken: APIHelper.getSafeString(json['refreshToken']),
    );
  }

  Map<String, dynamic> toJson() => {
        'user': user.toJson(),
        'accessToken': accessToken,
        'refreshToken': refreshToken,
      };

  static LoginReponse getSafeObject(dynamic unsafeResponseValue) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? LoginReponse.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : LoginReponse.empty();
}
