import 'package:waka/utils/helpers/helper.dart';

extension ListOfStringExtensions on List<String> {
  String safeFirst({String defaultValue = ''}) =>
      AppHelper.getFirstSafeString(this, defaultValue: defaultValue);
}
