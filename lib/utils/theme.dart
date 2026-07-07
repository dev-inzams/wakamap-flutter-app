import 'package:flutter/material.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/ui/constants/colors.dart';

class AppTheme {
  static final appThemeData = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColor.primary),
    useMaterial3: true,
    fontFamily: AppUIConstants.fontFamilyMulish,
    scaffoldBackgroundColor: AppColor.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.lightGreen,
      centerTitle: true,
      iconTheme: IconThemeData(color: AppColor.primary),
      scrolledUnderElevation: 0,
    ),
    bottomNavigationBarTheme:
        const BottomNavigationBarThemeData(backgroundColor: Colors.white),
    bottomSheetTheme: const BottomSheetThemeData(backgroundColor: Colors.white),
    buttonTheme: ButtonThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColor.button),
      buttonColor: AppColor.button,
      height: 47,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      fillColor: Colors.white,
      filled: true,
      hintStyle: TextStyle(color: AppColor.hintText),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(6)),
        borderSide:
            BorderSide(color: AppColor.textFieldBorder20Percent, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(6)),
        borderSide: BorderSide(
          color: AppColor.textFieldBorder20Percent,
          width: 1,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 47),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          fontFamily: AppUIConstants.fontFamilyMulish,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: AppColor.button,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: AppColor.button,
        minimumSize: const Size(64, 47),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          fontFamily: AppUIConstants.fontFamilyMulish,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // Rounded shape
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.button,
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          fontFamily: AppUIConstants.fontFamilyMulish,
        ),
        minimumSize: const Size(64, 47),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColor.button,
        minimumSize: const Size(64, 47),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          fontFamily: AppUIConstants.fontFamilyMulish,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    dividerTheme:
        DividerThemeData(thickness: 1, space: 1, color: AppColor.divider),
  );
}
