import 'package:intl/intl.dart';
import 'package:waka/utils/helpers/api_helper.dart';

extension DateTimeExtension on DateTime {
  String formatted(String pattern) => DateFormat(pattern).format(this);
  String toServerDateTime() => APIHelper.toServerDateTimeFormat(this);
}
