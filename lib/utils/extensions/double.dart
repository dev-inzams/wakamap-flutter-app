import 'package:waka/utils/helpers/helper.dart';

extension DoubleExtensions on double {
  String toFormattedAmount() => AppHelper.getFormattedAmount(this);
}
