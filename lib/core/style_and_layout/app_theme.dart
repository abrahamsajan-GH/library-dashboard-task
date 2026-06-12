import 'package:flutter/material.dart';
import 'package:marcus_evans/core/style_and_layout/app_colors.dart';
import 'package:marcus_evans/core/style_and_layout/app_constants.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    // Base Theme Configuration
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: "ClashDisplay",
    primaryColor: AppColors.orange,
    scaffoldBackgroundColor: AppColors.background,

    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppColors.orange,
      circularTrackColor: AppColors.orange.withValues(alpha: 0.2),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.black,
      iconTheme: IconThemeData(color: AppColors.black),
      actionsIconTheme: IconThemeData(color: AppColors.black),
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: "ClashDisplay",
      ),
      // This ensures the automatic back button uses the foregroundColor
      toolbarTextStyle: TextStyle(color: AppColors.black),
      systemOverlayStyle: null,
    ),

    dialogTheme: const DialogThemeData(
      backgroundColor: AppColors.white, // Dialog background
      titleTextStyle: TextStyle(
        color: AppColors.black,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        fontFamily: "ClashDisplay",
      ),
      contentTextStyle: TextStyle(
        color: AppColors.darkGrey,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        fontFamily: "ClashDisplay",
      ),
    ),

    // Icon Themes
    iconTheme: const IconThemeData(color: AppColors.white),
    iconButtonTheme: const IconButtonThemeData(
      style: ButtonStyle(iconColor: WidgetStatePropertyAll(AppColors.white)),
    ),

    // Button Themes
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.all(AppColors.black),
        iconColor: const WidgetStatePropertyAll(AppColors.black),
        textStyle: WidgetStateProperty.all(
          const TextStyle(
            color: AppColors.black,
            fontFamily: "ClashDisplay",
          ),
        ),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
        iconColor: AppColors.white,
        elevation: 0,
        foregroundColor: AppColors.white,
        backgroundColor: AppColors.orange,
        shadowColor: Colors.transparent,
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          fontFamily: "ClashDisplay",
          color: AppColors.white,
        ),
        shape: RoundedRectangleBorder(borderRadius: Constants.br16),
      ),
    ),

    // Notification Theme
    snackBarTheme: const SnackBarThemeData(closeIconColor: AppColors.white),

    // Form Theme
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      labelStyle: const TextStyle(color: AppColors.grey),
      floatingLabelStyle: const TextStyle(color: AppColors.orange),
      border: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.lightGrey2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.lightGrey2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.orange, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.red, width: 2),
      ),
    ),

    // Text Theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.black,
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: AppColors.black,
        fontSize: 28,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        color: AppColors.black,
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.black,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.black,
      ),
      bodyLarge: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 16,
        color: AppColors.black,
      ),
      bodyMedium: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 14,
        color: AppColors.black,
      ),
      bodySmall: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 12,
        color: AppColors.black,
      ),
    ),
  );

  static final darkTheme = ThemeData(
    // Base Theme Configuration
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: "ClashDisplay",
    primaryColor: AppColors.orange,
    scaffoldBackgroundColor: AppColors.darkBg,

    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: AppColors.orange,
      circularTrackColor: AppColors.orange.withValues(alpha: 0.2),
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBg,
      foregroundColor: AppColors.white,
      iconTheme: IconThemeData(color: AppColors.white),
      actionsIconTheme: IconThemeData(color: AppColors.white),
      titleTextStyle: TextStyle(
        color: AppColors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: "ClashDisplay",
      ),
      // This ensures the automatic back button uses the foregroundColor
      toolbarTextStyle: TextStyle(color: AppColors.white),
      systemOverlayStyle: null,
    ),

    dialogTheme: const DialogThemeData(
      backgroundColor: AppColors.black, // Dialog background
      titleTextStyle: TextStyle(
        color: AppColors.white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        fontFamily: "ClashDisplay",
      ),
      contentTextStyle: TextStyle(
        color: AppColors.lightGrey2,
        fontSize: 16,
        fontWeight: FontWeight.w400,
        fontFamily: "ClashDisplay",
      ),
    ),

    // Icon Themes
    iconTheme: const IconThemeData(color: AppColors.white),
    iconButtonTheme: const IconButtonThemeData(
      style: ButtonStyle(iconColor: WidgetStatePropertyAll(AppColors.white)),
    ),

    // Button Themes
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.all(AppColors.white),
        iconColor: const WidgetStatePropertyAll(AppColors.white),
        textStyle: WidgetStateProperty.all(
          const TextStyle(
            color: AppColors.white,
            fontFamily: "ClashDisplay",
          ),
        ),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 28),
        iconColor: AppColors.white,
        elevation: 0,
        foregroundColor: AppColors.white,
        backgroundColor: AppColors.orange,
        shadowColor: Colors.transparent,
        textStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          fontFamily: "ClashDisplay",
          color: AppColors.white,
        ),
        shape: RoundedRectangleBorder(borderRadius: Constants.br8),
      ),
    ),

    // Notification Theme
    snackBarTheme: const SnackBarThemeData(closeIconColor: AppColors.white),

    // Form Theme
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      labelStyle: const TextStyle(color: AppColors.lightGrey),
      floatingLabelStyle: const TextStyle(color: AppColors.orange),
      border: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.lightGrey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.lightGrey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.orange, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: Constants.br8,
        borderSide: const BorderSide(color: AppColors.red, width: 2),
      ),
    ),

    // Text Theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: AppColors.white,
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      headlineMedium: TextStyle(
        color: AppColors.white,
        fontSize: 28,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        color: AppColors.white,
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: AppColors.white,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.white,
      ),
      bodyLarge: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 16,
        color: AppColors.white,
      ),
      bodyMedium: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 14,
        color: AppColors.white,
      ),
      bodySmall: TextStyle(
        fontWeight: FontWeight.normal,
        fontSize: 12,
        color: AppColors.white,
      ),
    ),
  );
}
