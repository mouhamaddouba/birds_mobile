import 'package:flutter/material.dart';

import '../../../utils/app_colors_utils.dart';

abstract class Theme01FlavorsColorsLight {
  ///region Birds

  // Plumage teal: the deep green of a pigeon's neck sheen.
  static const primaryBirds = Color(0xFF0F6E6A);

  static const onPrimaryBirds = Color(0xFFFFFFFF);
  static final primaryContainerBirds = AppColorsUtils.tint(primaryBirds, 0.2);
  static final onPrimaryContainerBirds = AppColorsUtils.shade(primaryBirds, 0.8);
  static final primaryFixedBirds = AppColorsUtils.tint(primaryBirds, 0.4);
  static final primaryFixedDimBirds = AppColorsUtils.tint(primaryBirds, 0.6);
  static final onPrimaryFixedBirds = AppColorsUtils.shade(primaryBirds, 0.7);
  static final onPrimaryFixedVariantBirds = AppColorsUtils.tint(primaryBirds, 0.3);

  static final secondaryBirds = AppColorsUtils.tint(primaryBirds, 0.5);
  static final onSecondaryBirds = AppColorsUtils.shade(primaryBirds, 0.9);
  static final secondaryContainerBirds = AppColorsUtils.tint(primaryBirds, 0.6);
  static final onSecondaryContainerBirds = AppColorsUtils.shade(primaryBirds, 0.8);
  static final secondaryFixedBirds = AppColorsUtils.tint(primaryBirds, 0.7);
  static final secondaryFixedDimBirds = AppColorsUtils.tint(primaryBirds, 0.8);
  static final onSecondaryFixedBirds = AppColorsUtils.shade(primaryBirds, 0.7);
  static final onSecondaryFixedVariantBirds = AppColorsUtils.tint(primaryBirds, 0.4);

  static final tertiaryBirds = AppColorsUtils.tint(primaryBirds, 0.5);
  static final onTertiaryBirds = AppColorsUtils.shade(primaryBirds, 0.9);
  static final tertiaryContainerBirds = AppColorsUtils.tint(primaryBirds, 0.7);
  static final onTertiaryContainerBirds = AppColorsUtils.shade(primaryBirds, 0.8);
  static final tertiaryFixedBirds = AppColorsUtils.tint(primaryBirds, 0.7);
  static final tertiaryFixedDimBirds = AppColorsUtils.tint(primaryBirds, 0.8);
  static final onTertiaryFixedBirds = AppColorsUtils.shade(primaryBirds, 0.8);
  static final onTertiaryFixedVariantBirds = AppColorsUtils.tint(primaryBirds, 0.5);

  static const errorBirds = Color(0xFFB3261E);
  static const onErrorBirds = Color(0xFF601410);
  static const errorContainerBirds = Color(0xFF8C1D18);
  static const onErrorContainerBirds = Color(0xFFF9DEDC);

  // Warm paper surfaces instead of flat grey.
  static const surfaceBirds = Color(0xFFFFFDF9);
  static const onSurfaceBirds = Color(0xFF1C1A17);
  static final surfaceDimBirds = AppColorsUtils.tint(surfaceBirds, 0.2);
  static final surfaceBrightBirds = AppColorsUtils.shade(surfaceBirds, 0.2);
  static final surfaceContainerLowestBirds = AppColorsUtils.tint(surfaceBirds, 0.5);
  static final surfaceContainerLowBirds = AppColorsUtils.tint(surfaceBirds, 0.4);
  static final surfaceContainerBirds = AppColorsUtils.tint(surfaceBirds, 0.3);
  static final surfaceContainerHighBirds = AppColorsUtils.shade(surfaceBirds, 0.3);
  static final surfaceContainerHighestBirds = AppColorsUtils.shade(surfaceBirds, 0.5);

  static final onSurfaceVariantBirds = AppColorsUtils.tint(onSurfaceBirds, 0.2);
  static final outlineBirds = AppColorsUtils.tint(onSurfaceBirds, 0.4);
  static final outlineVariantBirds = AppColorsUtils.tint(onSurfaceBirds, 0.6);

  static const shadowBirds = Color(0xFF000000); // Black
  static const scrimBirds = Color(0xFF000000); // Black
  static final inverseSurfaceBirds = AppColorsUtils.shade(surfaceBirds, 0.9);
  static final onInverseSurfaceBirds = AppColorsUtils.tint(surfaceBirds, 0.9);
  static final inversePrimaryBirds = AppColorsUtils.tint(primaryBirds, 0.7);
  static final surfaceTintBirds = AppColorsUtils.tint(primaryBirds, 0.3);

  ///endregion Birds
}
