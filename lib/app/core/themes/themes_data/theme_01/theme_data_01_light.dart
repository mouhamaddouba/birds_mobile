import 'package:birds_mobile/app/core/extensions/colors_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/app_fonts.dart';
import 'package:birds_mobile/app/core/values/constants/app_constants.dart';
import 'package:flutter/material.dart';

import '../../../motion/app_depth_page_transitions_builder.dart';

import 'theme_01_scheme_light.dart';

final themeData01Light = ThemeData(
  useMaterial3: true,
  colorScheme: theme01SchemeLight,
  scaffoldBackgroundColor: const Color(0xFFF6F2EB),
  bottomSheetTheme: BottomSheetThemeData(
    backgroundColor: theme01SchemeLight.surface,
    surfaceTintColor: Colors.transparent,
    showDragHandle: true,
    dragHandleColor: theme01SchemeLight.onSurface.withValues(alpha: 0.18),
    dragHandleSize: const Size(40, 4),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(28),
      ),
    ),
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: theme01SchemeLight.surface,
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
  applyElevationOverlayColor: true,
  brightness: Brightness.light,
  canvasColor: const Color(0xFFF6F2EB),
  cardColor: theme01SchemeLight.surface,
  indicatorColor: AppColors.indicator,
  dividerColor: AppColors.gray01,
  focusColor: theme01SchemeLight.primary,
  hoverColor: theme01SchemeLight.primary.applyOpacity(
    value: AppConstants.opacity_03,
  ),
  highlightColor: theme01SchemeLight.primary.applyOpacity(
    value: AppConstants.opacity_03,
  ),
  splashColor: AppColors.transparent,
  unselectedWidgetColor: theme01SchemeLight.surface,
  disabledColor: AppColors.gray01,
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: theme01SchemeLight.surface,
    unselectedItemColor: AppColors.transparent,
    selectedItemColor: theme01SchemeLight.primary.applyOpacity(),
    selectedIconTheme: IconThemeData(
      size: AppDimensions.iconSize24,
      color: theme01SchemeLight.primary,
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
    foregroundColor: theme01SchemeLight.onPrimary,
    backgroundColor: theme01SchemeLight.primary,
    focusColor: theme01SchemeLight.primary.applyOpacity(
      value: AppConstants.opacity_03,
    ),
    hoverColor: theme01SchemeLight.primary.applyOpacity(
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
      color: AppColors.black00,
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
      color: AppColors.black00,
    ),

    /// Headline2
    displayMedium: TextStyle(
      fontSize: AppDimensions.fontSize60,
      fontWeight: FontWeight.w400,
      color: AppColors.black00,
    ),

    /// Headline3
    displaySmall: TextStyle(
      fontSize: AppDimensions.fontSize48,
      fontWeight: FontWeight.w400,
      color: AppColors.black00,
    ),

    /// Headline4
    headlineMedium: TextStyle(
      fontSize: AppDimensions.fontSize24,
      fontWeight: FontWeight.w500,
      color: AppColors.black00,
    ),

    /// Headline5
    headlineSmall: TextStyle(
      fontSize: AppDimensions.fontSize18,
      fontWeight: FontWeight.w500,
      color: AppColors.black00,
    ),

    headlineLarge: TextStyle(
      fontSize: AppDimensions.fontSize34,
      fontWeight: FontWeight.w500,
      color: AppColors.black00,
    ),

    /// Headline6
    titleLarge: TextStyle(
      fontSize: AppDimensions.fontSize20,
      fontWeight: FontWeight.w500,
      color: AppColors.black00,
    ),

    /// Subtitle1
    titleMedium: TextStyle(
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w500,
      color: AppColors.black00,
    ),

    /// Subtitle2
    titleSmall: TextStyle(
      fontSize: AppDimensions.fontSize12,
      fontWeight: FontWeight.w500,
      color: AppColors.subtitleTextLight,
    ),

    /// BodyText1
    bodyLarge: TextStyle(
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w400,
      color: AppColors.black87,
    ),

    /// BodyText2
    bodyMedium: TextStyle(
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w400,
      color: AppColors.black87,
    ),

    /// Caption
    bodySmall: TextStyle(
      fontSize: AppDimensions.fontSize12,
      fontWeight: FontWeight.w400,
      color: AppColors.black54,
    ),

    /// Button
    labelLarge: TextStyle(
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w500,
      color: AppColors.labelTextLight,
    ),

    labelMedium: TextStyle(
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w500,
      color: AppColors.label,
    ),

    /// OverLine
    labelSmall: TextStyle(
      fontSize: AppDimensions.fontSize08,
      fontWeight: FontWeight.w500,
      color: AppColors.labelTextLight,
    ),
  ),
  textSelectionTheme: const TextSelectionThemeData(),
  tooltipTheme: const TooltipThemeData(
    textStyle: TextStyle(
      fontSize: AppDimensions.fontSize16,
      fontWeight: FontWeight.w500,
      // color: AppColors.surfaceLight,
      fontFamily: AppFonts.tajawal,
    ),
  ),
);
