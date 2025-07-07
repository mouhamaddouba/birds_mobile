import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsLight {
  ///region Tekram

  static const primaryTekram = Color(0xFFFCAF2C);

  static const onPrimaryTekram = Color(0xFFFCFCFC);
  static final primaryContainerTekram = AppColorsUtils.tint(primaryTekram, 0.2);
  static final onPrimaryContainerTekram = AppColorsUtils.shade(primaryTekram, 0.8);
  static final primaryFixedTekram = AppColorsUtils.tint(primaryTekram, 0.4);
  static final primaryFixedDimTekram = AppColorsUtils.tint(primaryTekram, 0.6);
  static final onPrimaryFixedTekram = AppColorsUtils.shade(primaryTekram, 0.7);
  static final onPrimaryFixedVariantTekram = AppColorsUtils.tint(primaryTekram, 0.3);

  static final secondaryTekram = AppColorsUtils.tint(primaryTekram, 0.5);
  static final onSecondaryTekram = AppColorsUtils.shade(primaryTekram, 0.9);
  static final secondaryContainerTekram = AppColorsUtils.tint(primaryTekram, 0.6);
  static final onSecondaryContainerTekram = AppColorsUtils.shade(primaryTekram, 0.8);
  static final secondaryFixedTekram = AppColorsUtils.tint(primaryTekram, 0.7);
  static final secondaryFixedDimTekram = AppColorsUtils.tint(primaryTekram, 0.8);
  static final onSecondaryFixedTekram = AppColorsUtils.shade(primaryTekram, 0.7);
  static final onSecondaryFixedVariantTekram = AppColorsUtils.tint(primaryTekram, 0.4);

  static final tertiaryTekram = AppColorsUtils.tint(primaryTekram, 0.5);
  static final onTertiaryTekram = AppColorsUtils.shade(primaryTekram, 0.9);
  static final tertiaryContainerTekram = AppColorsUtils.tint(primaryTekram, 0.7);
  static final onTertiaryContainerTekram = AppColorsUtils.shade(primaryTekram, 0.8);
  static final tertiaryFixedTekram = AppColorsUtils.tint(primaryTekram, 0.7);
  static final tertiaryFixedDimTekram = AppColorsUtils.tint(primaryTekram, 0.8);
  static final onTertiaryFixedTekram = AppColorsUtils.shade(primaryTekram, 0.8);
  static final onTertiaryFixedVariantTekram = AppColorsUtils.tint(primaryTekram, 0.5);

  static const errorTekram = Color(0xFFF2B8B5);
  static const onErrorTekram = Color(0xFF601410);
  static const errorContainerTekram = Color(0xFF8C1D18);
  static const onErrorContainerTekram = Color(0xFFF9DEDC);

  static const surfaceTekram = Color(0xFFF5F5F5);
  static const onSurfaceTekram = Color(0xFF121814);
  static final surfaceDimTekram = AppColorsUtils.tint(surfaceTekram, 0.2);
  static final surfaceBrightTekram = AppColorsUtils.shade(surfaceTekram, 0.2);
  static final surfaceContainerLowestTekram = AppColorsUtils.tint(surfaceTekram, 0.5);
  static final surfaceContainerLowTekram = AppColorsUtils.tint(surfaceTekram, 0.4);
  static final surfaceContainerTekram = AppColorsUtils.tint(surfaceTekram, 0.3);
  static final surfaceContainerHighTekram = AppColorsUtils.shade(surfaceTekram, 0.3);
  static final surfaceContainerHighestTekram = AppColorsUtils.shade(surfaceTekram, 0.5);

  static final onSurfaceVariantTekram = AppColorsUtils.tint(onSurfaceTekram, 0.2);
  static final outlineTekram = AppColorsUtils.tint(onSurfaceTekram, 0.4);
  static final outlineVariantTekram = AppColorsUtils.tint(onSurfaceTekram, 0.6);

  static const shadowTekram = Color(0xFF000000); // Black
  static const scrimTekram = Color(0xFF000000); // Black
  static final inverseSurfaceTekram = AppColorsUtils.shade(surfaceTekram, 0.9);
  static final onInverseSurfaceTekram = AppColorsUtils.tint(surfaceTekram, 0.9);
  static final inversePrimaryTekram = AppColorsUtils.tint(primaryTekram, 0.7);
  static final surfaceTintTekram = AppColorsUtils.tint(primaryTekram, 0.3);

  ///endregion Tekram
}
