import 'package:get/get_utils/src/get_utils/get_utils.dart';

class ValidatorHelper {
  static bool isPasswordMoreThanMinimumLength(
    String? text, {
    int minimumLength = 8,
  }) =>
      ((text?.length ?? 0) >= minimumLength);

  static bool isPasswordHasUppercaseCharacter(String? text) =>
      RegExp(r'(?=.*?[A-Z])').hasMatch(text ?? '');

  static bool isPasswordHasLowercaseCharacter(String? text) =>
      RegExp(r'(?=.*?[a-z])').hasMatch(text ?? '');

  static bool isPasswordHasDigitCharacter(String? text) =>
      RegExp(r'(?=.*?[0-9])').hasMatch(text ?? '');

  static bool isPasswordHasSpecialCharacter(String? text) =>
      RegExp(r'(?=.*?[!@#$%^&*])').hasMatch(text ?? '');

  static String? emailOrPhoneValidator(String? text) {
    if (text == null || text.isEmpty) {
      return 'Please enter a email or phone number';
    }
    final isValidPhoneNumber = GetUtils.isPhoneNumber(text);
    final isValidEmail = GetUtils.isEmail(text);
    if ((isValidEmail == false) && (isValidPhoneNumber == false)) {
      return 'Please enter a valid email or phone number';
    }
    return null;
  }

  static String? nameValidator(String? text) {
    if (text == null || text.isEmpty) {
      return 'Please enter a name';
    }
    if (text.length < 2) {
      return 'Please enter a name at least 2 character';
    }
    return null;
  }

  static String? emailValidator(String? text) {
    if (text == null || text.isEmpty) {
      return 'Please enter a email';
    }
    if (GetUtils.isEmail(text) == false) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  static String? phoneValidator(String? text) {
    if (text == null || text.isEmpty) {
      return 'Please enter a phone number';
    }
    if (GetUtils.isPhoneNumber(text) == false) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  static String? loginPasswordValidator(String? text) {
    if (text == null || text.isEmpty) {
      return 'Please enter password';
    }
    return null;
  }

  static String? createPasswordValidator(String? text) {
    if (text == null || text.isEmpty) {
      return 'Please enter password';
    }
    if (!isPasswordMoreThanMinimumLength(text)) {
      return 'Password must be at least 8 characters long';
    }
    if (!isPasswordHasUppercaseCharacter(text)) {
      return 'Password must include at least 1 uppercase letter';
    }
    if (!isPasswordHasLowercaseCharacter(text)) {
      return 'Password must include at least 1 lowercase letter';
    }
    if (!isPasswordHasDigitCharacter(text)) {
      return 'Password must include at least 1 number';
    }
    return null;
  }
}
