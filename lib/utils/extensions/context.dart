import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSzie => MediaQuery.sizeOf(this);
  bool get isKeyboardOpen => mediaQuery.viewInsets.bottom != 0;
}
