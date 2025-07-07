import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsDark {
  ///region Tekram

  static const primaryTekram = Color(0xFFFCAF2C);

  static const onPrimaryTekram = Color(0xFFFFFFFF);
  static final primaryContainerTekram = AppColorsUtils.shade(primaryTekram, 0.2);
  static final onPrimaryContainerTekram = AppColorsUtils.tint(primaryTekram, 0.8);
  static final primaryFixedTekram = AppColorsUtils.shade(primaryTekram, 0.4);
  static final primaryFixedDimTekram = AppColorsUtils.shade(primaryTekram, 0.6);
  static final onPrimaryFixedTekram = AppColorsUtils.tint(primaryTekram, 0.7);
  static final onPrimaryFixedVariantTekram = AppColorsUtils.shade(primaryTekram, 0.3);

  static final secondaryTekram = AppColorsUtils.shade(primaryTekram, 0.5);
  static final onSecondaryTekram = AppColorsUtils.tint(primaryTekram, 0.9);
  static final secondaryContainerTekram = AppColorsUtils.shade(primaryTekram, 0.6);
  static final onSecondaryContainerTekram = AppColorsUtils.tint(primaryTekram, 0.8);
  static final secondaryFixedTekram = AppColorsUtils.shade(primaryTekram, 0.7);
  static final secondaryFixedDimTekram = AppColorsUtils.shade(primaryTekram, 0.8);
  static final onSecondaryFixedTekram = AppColorsUtils.tint(primaryTekram, 0.7);
  static final onSecondaryFixedVariantTekram = AppColorsUtils.shade(primaryTekram, 0.4);

  static final tertiaryTekram = AppColorsUtils.shade(primaryTekram, 0.5);
  static final onTertiaryTekram = AppColorsUtils.tint(primaryTekram, 0.9);
  static final tertiaryContainerTekram = AppColorsUtils.shade(primaryTekram, 0.7);
  static final onTertiaryContainerTekram = AppColorsUtils.tint(primaryTekram, 0.8);
  static final tertiaryFixedTekram = AppColorsUtils.shade(primaryTekram, 0.7);
  static final tertiaryFixedDimTekram = AppColorsUtils.shade(primaryTekram, 0.8);
  static final onTertiaryFixedTekram = AppColorsUtils.tint(primaryTekram, 0.8);
  static final onTertiaryFixedVariantTekram = AppColorsUtils.shade(primaryTekram, 0.5);

  static const errorTekram = Color(0xFFF2B8B5);
  static const onErrorTekram = Color(0xFF601410);
  static const errorContainerTekram = Color(0xFF8C1D18);
  static const onErrorContainerTekram = Color(0xFFF9DEDC);

  static const surfaceTekram = Color(0xFF181105);
  static const onSurfaceTekram = Color(0xFFE6E1E5);
  static final surfaceDimTekram = AppColorsUtils.shade(surfaceTekram, 0.2);
  static final surfaceBrightTekram = AppColorsUtils.tint(surfaceTekram, 0.2);
  static final surfaceContainerLowestTekram = AppColorsUtils.shade(surfaceTekram, 0.5);
  static final surfaceContainerLowTekram = AppColorsUtils.shade(surfaceTekram, 0.4);
  static final surfaceContainerTekram = AppColorsUtils.shade(surfaceTekram, 0.3);
  static final surfaceContainerHighTekram = AppColorsUtils.tint(surfaceTekram, 0.3);
  static final surfaceContainerHighestTekram = AppColorsUtils.tint(surfaceTekram, 0.5);

  static final onSurfaceVariantTekram = AppColorsUtils.shade(onSurfaceTekram, 0.2);
  static final outlineTekram = AppColorsUtils.shade(onSurfaceTekram, 0.4);
  static final outlineVariantTekram = AppColorsUtils.shade(onSurfaceTekram, 0.6);

  static const shadowTekram = Color(0xFF000000);
  static const scrimTekram = Color(0xFF000000);
  static final inverseSurfaceTekram = AppColorsUtils.tint(surfaceTekram, 0.9);
  static final onInverseSurfaceTekram = AppColorsUtils.shade(surfaceTekram, 0.9);
  static final inversePrimaryTekram = AppColorsUtils.shade(primaryTekram, 0.7);
  static final surfaceTintTekram = AppColorsUtils.shade(primaryTekram, 0.3);

  ///endregion Tekram
}
