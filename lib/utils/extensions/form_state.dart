import 'package:flutter/material.dart';

extension FormStateExtensions on FormState {
  bool get isInvalid => validate() == false;
}
