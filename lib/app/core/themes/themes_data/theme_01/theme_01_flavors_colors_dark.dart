import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsDark {
  ///region Birds

  static const primaryBirds = Color(0xFF4FC3B0);

  static const onPrimaryBirds = Color(0xFF062B28);
  static final primaryContainerBirds = AppColorsUtils.shade(primaryBirds, 0.2);
  static final onPrimaryContainerBirds = AppColorsUtils.tint(primaryBirds, 0.8);
  static final primaryFixedBirds = AppColorsUtils.shade(primaryBirds, 0.4);
  static final primaryFixedDimBirds = AppColorsUtils.shade(primaryBirds, 0.6);
  static final onPrimaryFixedBirds = AppColorsUtils.tint(primaryBirds, 0.7);
  static final onPrimaryFixedVariantBirds = AppColorsUtils.shade(primaryBirds, 0.3);

  static final secondaryBirds = AppColorsUtils.shade(primaryBirds, 0.5);
  static final onSecondaryBirds = AppColorsUtils.tint(primaryBirds, 0.9);
  static final secondaryContainerBirds = AppColorsUtils.shade(primaryBirds, 0.6);
  static final onSecondaryContainerBirds = AppColorsUtils.tint(primaryBirds, 0.8);
  static final secondaryFixedBirds = AppColorsUtils.shade(primaryBirds, 0.7);
  static final secondaryFixedDimBirds = AppColorsUtils.shade(primaryBirds, 0.8);
  static final onSecondaryFixedBirds = AppColorsUtils.tint(primaryBirds, 0.7);
  static final onSecondaryFixedVariantBirds = AppColorsUtils.shade(primaryBirds, 0.4);

  static final tertiaryBirds = AppColorsUtils.shade(primaryBirds, 0.5);
  static final onTertiaryBirds = AppColorsUtils.tint(primaryBirds, 0.9);
  static final tertiaryContainerBirds = AppColorsUtils.shade(primaryBirds, 0.7);
  static final onTertiaryContainerBirds = AppColorsUtils.tint(primaryBirds, 0.8);
  static final tertiaryFixedBirds = AppColorsUtils.shade(primaryBirds, 0.7);
  static final tertiaryFixedDimBirds = AppColorsUtils.shade(primaryBirds, 0.8);
  static final onTertiaryFixedBirds = AppColorsUtils.tint(primaryBirds, 0.8);
  static final onTertiaryFixedVariantBirds = AppColorsUtils.shade(primaryBirds, 0.5);

  static const errorBirds = Color(0xFFF2B8B5);
  static const onErrorBirds = Color(0xFF601410);
  static const errorContainerBirds = Color(0xFF8C1D18);
  static const onErrorContainerBirds = Color(0xFFF9DEDC);

  static const surfaceBirds = Color(0xFF1E1C1A);
  static const onSurfaceBirds = Color(0xFFECE6DF);
  static final surfaceDimBirds = AppColorsUtils.shade(surfaceBirds, 0.2);
  static final surfaceBrightBirds = AppColorsUtils.tint(surfaceBirds, 0.2);
  static final surfaceContainerLowestBirds = AppColorsUtils.shade(surfaceBirds, 0.5);
  static final surfaceContainerLowBirds = AppColorsUtils.shade(surfaceBirds, 0.4);
  static final surfaceContainerBirds = AppColorsUtils.shade(surfaceBirds, 0.3);
  static final surfaceContainerHighBirds = AppColorsUtils.tint(surfaceBirds, 0.3);
  static final surfaceContainerHighestBirds = AppColorsUtils.tint(surfaceBirds, 0.5);

  static final onSurfaceVariantBirds = AppColorsUtils.shade(onSurfaceBirds, 0.2);
  static final outlineBirds = AppColorsUtils.shade(onSurfaceBirds, 0.4);
  static final outlineVariantBirds = AppColorsUtils.shade(onSurfaceBirds, 0.6);

  static const shadowBirds = Color(0xFF000000);
  static const scrimBirds = Color(0xFF000000);
  static final inverseSurfaceBirds = AppColorsUtils.tint(surfaceBirds, 0.9);
  static final onInverseSurfaceBirds = AppColorsUtils.shade(surfaceBirds, 0.9);
  static final inversePrimaryBirds = AppColorsUtils.shade(primaryBirds, 0.7);
  static final surfaceTintBirds = AppColorsUtils.shade(primaryBirds, 0.3);

  ///endregion Birds
}
