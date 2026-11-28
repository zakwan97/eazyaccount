import 'package:flutter/material.dart';
import 'package:upsi_accounting/app/utils/app_sizer.dart';
import 'package:upsi_accounting/app/utils/constant.dart';

class AppTheme {
  static InputBorder? getDefaultInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(
        color: CustomColors.grey30,
      ),
    );
  }

  static InputBorder? getErrorInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: CustomColors.deepError),
    );
  }

  static ThemeData defaultTheme = ThemeData(
    useMaterial3: false,
    appBarTheme: const AppBarTheme(
      backgroundColor: CustomColors.primaryColor,
    ),
    colorScheme: ColorScheme.fromSwatch(
      accentColor: CustomColors.primaryColor,
    ),
    fontFamily: FontFamily.roboto.name,
    primaryColor: CustomColors.primaryColor,
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: CustomColors.primaryColor,
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 16,
      ),
      fillColor: Colors.white,
      border: getDefaultInputBorder(),
      enabledBorder: getDefaultInputBorder(),
      focusedBorder: getDefaultInputBorder(),
      focusedErrorBorder: getErrorInputBorder(),
      errorBorder: getErrorInputBorder(),
      errorMaxLines: 10,
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStateProperty.all<TextStyle>(
          const TextStyle(
            fontSize: 16,
          ),
        ),
      ),
    ),
    textTheme: ThemeData.light().textTheme.copyWith(
          displayLarge: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.w900,
            color: Colors.black,
            letterSpacing: 0,
          ),
          displayMedium: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            color: Colors.black,
            letterSpacing: 0,
          ),
          bodyLarge: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w900,
            color: Colors.black,
            letterSpacing: 0,
          ),
          bodyMedium: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
            letterSpacing: 0,
          ),
          bodySmall: const TextStyle(
            fontSize: 14,
            color: Colors.black,
            letterSpacing: 0,
          ),
          labelSmall: TextStyle(
            fontSize: AppSizer.sp12,
            color: Colors.black,
            letterSpacing: 0,
          ),
          labelMedium: TextStyle(
            fontSize: AppSizer.sp14,
            color: Colors.black,
            fontWeight: FontWeight.w400,
            height: AppSizer.sp1_3,
          ),
          labelLarge: TextStyle(
            fontSize: AppSizer.sp16,
            color: CustomColors.baseText,
            letterSpacing: 0,
            height: AppSizer.sp1_3,
            fontWeight: FontWeight.w400,
          ),
          titleLarge: TextStyle(
            fontSize: AppSizer.sp32,
            color: CustomColors.baseText,
            letterSpacing: 0,
            fontWeight: FontWeight.bold,
          ),
          titleMedium: TextStyle(
            fontSize: AppSizer.sp24,
            color: CustomColors.baseText,
            letterSpacing: 0,
            fontWeight: FontWeight.w700,
          ),
          titleSmall: TextStyle(
            fontSize: AppSizer.sp20,
            color: CustomColors.baseText,
            letterSpacing: 0,
            fontWeight: FontWeight.w700,
            height: AppSizer.sp1_3,
          ),
        ),
  );
}
