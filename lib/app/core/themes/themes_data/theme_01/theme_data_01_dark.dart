import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/app_fonts.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:flutter/material.dart';

import '../../../motion/app_depth_page_transitions_builder.dart';
import 'package:flutter/services.dart';

import 'theme_01_scheme_dark.dart';

final themeData01Dark = ThemeData(
  useMaterial3: true,
  colorScheme: theme01SchemeDark,
  scaffoldBackgroundColor: const Color(0xFF121110),
  bottomSheetTheme: BottomSheetThemeData(
    backgroundColor: theme01SchemeDark.surface,
    surfaceTintColor: Colors.transparent,
    showDragHandle: true,
    dragHandleColor: theme01SchemeDark.onSurface.withValues(alpha: 0.18),
    dragHandleSize: const Size(40, 4),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(28),
      ),
    ),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: theme01SchemeDark.surface,
    surfaceTintColor: Colors.transparent,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(26),
      ),
    ),
  ),
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {
      TargetPlatform.android: AppDepthPageTransitionsBuilder(),
      TargetPlatform.iOS: AppDepthPageTransitionsBuilder(),
      TargetPlatform.macOS: AppDepthPageTransitionsBuilder(),
      TargetPlatform.windows: AppDepthPageTransitionsBuilder(),
      TargetPlatform.linux: AppDepthPageTransitionsBuilder(),
      TargetPlatform.fuchsia: AppDepthPageTransitionsBuilder(),
    },
  ),
  applyElevationOverlayColor: false,
  brightness: Brightness.dark,
  canvasColor: const Color(0xFF121110),
  cardColor: theme01SchemeDark.surface,
  indicatorColor: AppColors.indicator,
  dividerColor: AppColors.gray02,
  focusColor: theme01SchemeDark.primary,
  hoverColor: theme01SchemeDark.primary.applyOpacity(
    value: AppConstants.opacity_03,
  ),
  highlightColor: theme01SchemeDark.primary.applyOpacity(
    value: AppConstants.opacity_03,
  ),
  splashColor: AppColors.transparent,
  unselectedWidgetColor: theme01SchemeDark.surface,
  disabledColor: AppColors.gray01,
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: theme01SchemeDark.surface,
    unselectedItemColor: AppColors.transparent,
    selectedItemColor: theme01SchemeDark.primary.applyOpacity(),
    selectedIconTheme: IconThemeData(
      size: AppDimensions.iconSize24,
      color: theme01SchemeDark.primary,
      opacity: null,
      fill: AppDimensions.zero,
      weight: null,
      grade: AppDimensions.zero,
      opticalSize: null,
      shadows: const [],
    ),
    unselectedIconTheme: const IconThemeData(
      size: AppDimensions.iconSize24,
      color: AppColors.white01,
      opacity: null,
      fill: AppDimensions.zero,
      weight: null,
      grade: AppDimensions.zero,
      opticalSize: null,
      shadows: [],
    ),
    elevation: AppDimensions.zero,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    foregroundColor: theme01SchemeDark.onPrimary,
    backgroundColor: theme01SchemeDark.primary,
    focusColor: theme01SchemeDark.primary.applyOpacity(
      value: AppConstants.opacity_03,
    ),
    hoverColor: theme01SchemeDark.primary.applyOpacity(
      value: AppConstants.opacity_03,
    ),
    splashColor: AppColors.gray01.applyOpacity(
      value: AppConstants.opacity_03,
    ),
    elevation: AppDimensions.elevation08,
    focusElevation: AppDimensions.elevation08,
    hoverElevation: AppDimensions.elevation08,
    disabledElevation: AppDimensions.zero,
    highlightElevation: AppDimensions.elevation16,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(
        Radius.circular(
          AppDimensions.radius08,
        ),
      ),
    ),
    enableFeedback: true,
    iconSize: AppDimensions.iconSize24,
    sizeConstraints: BoxConstraints.tight(
      const Size(
        AppDimensions.width56,
        AppDimensions.height56,
      ),
    ),
    smallSizeConstraints: BoxConstraints.tight(
      const Size(
        AppDimensions.width40,
        AppDimensions.height40,
      ),
    ),
    largeSizeConstraints: BoxConstraints.tight(
      const Size(
        AppDimensions.width64,
        AppDimensions.height64,
      ),
    ),
    extendedSizeConstraints: BoxConstraints.tight(
      const Size(
        AppDimensions.width156,
        AppDimensions.height36,
      ),
    ),
    extendedIconLabelSpacing: 8.0,
    extendedPadding: const EdgeInsets.symmetric(
      horizontal: AppDimensions.marginOrPadding16,
    ),
    extendedTextStyle: const TextStyle(
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w500,
      color: AppColors.white01,
    ),
    mouseCursor: WidgetStateProperty.all<MouseCursor?>(
      SystemMouseCursors.click,
    ),
  ),
  textTheme: const TextTheme(
    /// Headline1
    displayLarge: TextStyle(
      fontSize: AppDimensions.fontSize96,
      fontWeight: FontWeight.w300,
      color: AppColors.gray01,
    ),

    /// Headline2
    displayMedium: TextStyle(
      fontSize: AppDimensions.fontSize60,
      fontWeight: FontWeight.w400,
      color: AppColors.gray01,
    ),

    /// Headline3
    displaySmall: TextStyle(
      fontSize: AppDimensions.fontSize48,
      fontWeight: FontWeight.w400,
      color: AppColors.gray01,
    ),

    /// Headline4
    headlineMedium: TextStyle(
      fontSize: AppDimensions.fontSize24,
      fontWeight: FontWeight.w500,
      color: AppColors.gray01,
    ),

    /// Headline5
    headlineSmall: TextStyle(
      fontSize: AppDimensions.fontSize18,
      fontWeight: FontWeight.w500,
      color: AppColors.gray01,
    ),

    headlineLarge: TextStyle(
      fontSize: AppDimensions.fontSize34,
      fontWeight: FontWeight.w500,
      color: AppColors.gray01,
    ),

    /// Headline6
    titleLarge: TextStyle(
      fontSize: AppDimensions.fontSize20,
      fontWeight: FontWeight.w500,
      color: AppColors.gray01,
    ),

    /// Subtitle1
    titleMedium: TextStyle(
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w500,
      color: AppColors.gray01,
    ),

    /// Subtitle2
    titleSmall: TextStyle(
      fontSize: AppDimensions.fontSize12,
      fontWeight: FontWeight.w500,
      color: AppColors.subtitleTextDark,
    ),

    /// BodyText1
    bodyLarge: TextStyle(
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w400,
      color: AppColors.gray01,
    ),

    /// BodyText2
    bodyMedium: TextStyle(
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w400,
      color: AppColors.gray01,
    ),

    /// Caption
    bodySmall: TextStyle(
      fontSize: AppDimensions.fontSize12,
      fontWeight: FontWeight.w400,
      color: AppColors.gray01,
    ),

    /// Button
    labelLarge: TextStyle(
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w500,
      color: AppColors.labelTextDark,
    ),
    labelMedium: TextStyle(
      fontSize: AppDimensions.fontSize12,
      fontWeight: FontWeight.w500,
      color: AppColors.labelTextDark,
    ),

    /// OverLine
    labelSmall: TextStyle(
      fontSize: AppDimensions.fontSize08,
      fontWeight: FontWeight.w500,
      color: AppColors.labelTextDark,
    ),
  ),
  appBarTheme: AppBarTheme(
    color: AppColors.black02,
    elevation: 0,
    toolbarTextStyle: const TextTheme().bodyMedium,
    titleTextStyle: const TextTheme().titleLarge,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: AppColors.transparent,
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
      systemStatusBarContrastEnforced: false,
      systemNavigationBarColor: theme01SchemeDark.surface,
      systemNavigationBarDividerColor: theme01SchemeDark.surface,
      systemNavigationBarIconBrightness: Brightness.dark,
      systemNavigationBarContrastEnforced: true,
    ),
  ),
  textSelectionTheme: const TextSelectionThemeData(),
  tooltipTheme: TooltipThemeData(
    textStyle: TextStyle(
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w500,
      color: theme01SchemeDark.surface,
      fontFamily: AppFonts.tajawal,
    ),
  ),
);
