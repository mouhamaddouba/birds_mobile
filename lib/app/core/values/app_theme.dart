import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.green07,
    colorScheme: ColorScheme.light(
      primary: AppColors.green07,
      secondary: AppColors.blue,
      tertiary: AppColors.orange01,
      surface: AppColors.white01,
      background: AppColors.white05,
      error: AppColors.red01,
      onPrimary: AppColors.white01,
      onSecondary: AppColors.white01,
      onSurface: AppColors.black01,
      onBackground: AppColors.black01,
      onError: AppColors.white01,
    ),
    scaffoldBackgroundColor: AppColors.white05,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.green07,
      foregroundColor: AppColors.white01,
      elevation: AppDimensions.elevation02,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: AppDimensions.fontSize18,
        fontWeight: FontWeight.w600,
        color: AppColors.white01,
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: AppDimensions.fontSize24,
        fontWeight: FontWeight.bold,
        color: AppColors.black01,
      ),
      headlineMedium: TextStyle(
        fontSize: AppDimensions.fontSize20,
        fontWeight: FontWeight.w600,
        color: AppColors.black01,
      ),
      headlineSmall: TextStyle(
        fontSize: AppDimensions.fontSize18,
        fontWeight: FontWeight.w600,
        color: AppColors.black01,
      ),
      titleLarge: TextStyle(
        fontSize: AppDimensions.fontSize16,
        fontWeight: FontWeight.w500,
        color: AppColors.black01,
      ),
      titleMedium: TextStyle(
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
        color: AppColors.black02,
      ),
      titleSmall: TextStyle(
        fontSize: AppDimensions.fontSize12,
        fontWeight: FontWeight.w500,
        color: AppColors.black02,
      ),
      bodyLarge: TextStyle(
        fontSize: AppDimensions.fontSize16,
        fontWeight: FontWeight.normal,
        color: AppColors.black01,
      ),
      bodyMedium: TextStyle(
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.normal,
        color: AppColors.black02,
      ),
      bodySmall: TextStyle(
        fontSize: AppDimensions.fontSize12,
        fontWeight: FontWeight.normal,
        color: AppColors.gray01,
      ),
      labelLarge: TextStyle(
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
        color: AppColors.black01,
      ),
      labelMedium: TextStyle(
        fontSize: AppDimensions.fontSize12,
        fontWeight: FontWeight.w500,
        color: AppColors.gray01,
      ),
      labelSmall: TextStyle(
        fontSize: AppDimensions.fontSize10,
        fontWeight: FontWeight.w500,
        color: AppColors.gray01,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.green07,
        foregroundColor: AppColors.white01,
        elevation: AppDimensions.elevation02,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding24,
          vertical: AppDimensions.marginOrPadding16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
        textStyle: TextStyle(
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.green07,
        side: BorderSide(color: AppColors.green07, width: 2),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding24,
          vertical: AppDimensions.marginOrPadding16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
        textStyle: TextStyle(
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white01,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.gray05),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.gray05),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.green07, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.red01),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.red01, width: 2),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding16,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.white01,
      elevation: AppDimensions.elevation02,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding12,
      ),
    ),
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: AppColors.green04,
    colorScheme: ColorScheme.dark(
      primary: AppColors.green04,
      secondary: AppColors.blue,
      tertiary: AppColors.orange02,
      surface: AppColors.black01,
      background: AppColors.black02,
      error: AppColors.red03,
      onPrimary: AppColors.black01,
      onSecondary: AppColors.black01,
      onSurface: AppColors.white01,
      onBackground: AppColors.white01,
      onError: AppColors.white01,
    ),
    scaffoldBackgroundColor: AppColors.black02,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.black01,
      foregroundColor: AppColors.white01,
      elevation: AppDimensions.elevation02,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontSize: AppDimensions.fontSize18,
        fontWeight: FontWeight.w600,
        color: AppColors.white01,
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: AppDimensions.fontSize24,
        fontWeight: FontWeight.bold,
        color: AppColors.white01,
      ),
      headlineMedium: TextStyle(
        fontSize: AppDimensions.fontSize20,
        fontWeight: FontWeight.w600,
        color: AppColors.white01,
      ),
      headlineSmall: TextStyle(
        fontSize: AppDimensions.fontSize18,
        fontWeight: FontWeight.w600,
        color: AppColors.white01,
      ),
      titleLarge: TextStyle(
        fontSize: AppDimensions.fontSize16,
        fontWeight: FontWeight.w500,
        color: AppColors.white01,
      ),
      titleMedium: TextStyle(
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
        color: AppColors.gray01,
      ),
      titleSmall: TextStyle(
        fontSize: AppDimensions.fontSize12,
        fontWeight: FontWeight.w500,
        color: AppColors.gray01,
      ),
      bodyLarge: TextStyle(
        fontSize: AppDimensions.fontSize16,
        fontWeight: FontWeight.normal,
        color: AppColors.white01,
      ),
      bodyMedium: TextStyle(
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.normal,
        color: AppColors.gray01,
      ),
      bodySmall: TextStyle(
        fontSize: AppDimensions.fontSize12,
        fontWeight: FontWeight.normal,
        color: AppColors.gray02,
      ),
      labelLarge: TextStyle(
        fontSize: AppDimensions.fontSize14,
        fontWeight: FontWeight.w500,
        color: AppColors.white01,
      ),
      labelMedium: TextStyle(
        fontSize: AppDimensions.fontSize12,
        fontWeight: FontWeight.w500,
        color: AppColors.gray01,
      ),
      labelSmall: TextStyle(
        fontSize: AppDimensions.fontSize10,
        fontWeight: FontWeight.w500,
        color: AppColors.gray02,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.green04,
        foregroundColor: AppColors.black01,
        elevation: AppDimensions.elevation02,
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding24,
          vertical: AppDimensions.marginOrPadding16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
        textStyle: TextStyle(
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.green04,
        side: BorderSide(color: AppColors.green04, width: 2),
        padding: EdgeInsets.symmetric(
          horizontal: AppDimensions.marginOrPadding24,
          vertical: AppDimensions.marginOrPadding16,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
        textStyle: TextStyle(
          fontSize: AppDimensions.fontSize16,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.black03,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.gray09),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.gray09),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.green04, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.red03),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        borderSide: BorderSide(color: AppColors.red03, width: 2),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding16,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.black03,
      elevation: AppDimensions.elevation02,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      margin: EdgeInsets.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
        vertical: AppDimensions.marginOrPadding12,
      ),
    ),
  );
}
