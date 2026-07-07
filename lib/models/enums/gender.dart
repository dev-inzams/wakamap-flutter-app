import 'package:waka/utils/constants/constants.dart';

enum Gender {
  male(AppConstants.genderMale, 'Male'),
  female(AppConstants.genderFemale, 'Female'),
  other(AppConstants.genderOther, 'Other'),
  unknown('unknown', 'Unknown');

  final String value;
  final String viewableText;
  const Gender(this.value, this.viewableText);

  static Gender get defaultValue => Gender.unknown;

  static List<Gender> get list => [male, female, other];

  factory Gender.fromString(String value) {
    final Map<String, Gender> stringToEnumMap = {
      Gender.male.value: Gender.male,
      Gender.female.value: Gender.female,
      Gender.other.value: Gender.other,
      Gender.unknown.value: Gender.unknown,
    };
    return stringToEnumMap[value] ?? Gender.defaultValue;
  }
}
