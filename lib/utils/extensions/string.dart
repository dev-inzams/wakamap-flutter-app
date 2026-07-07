import 'package:intl/intl.dart';

extension StringExtension on String {
  DateTime? tryParseDateTimeFormatted(String pattern, {bool isUTC = false}) =>
      DateFormat(pattern).tryParse(this, isUTC);
}
