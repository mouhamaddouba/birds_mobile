import 'dart:ui';

import 'package:bird_matching_app/app/core/env/enums/flavor_enum.dart';
import 'package:bird_matching_app/app/core/env/env_configs.dart';
import 'package:bird_matching_app/app/core/themes/themes_data/theme_01/theme_01_flavors_colors_light.dart';

abstract class Theme01ColorsLight {
  static Color get primary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.primaryTekram;
    }

    return Theme01FlavorsColorsLight.primaryTekram;
  }

  static Color get onPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onPrimaryTekram;
    }

    return Theme01FlavorsColorsLight.onPrimaryTekram;
  }

  static Color get primaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.primaryContainerTekram;
    }

    return Theme01FlavorsColorsLight.primaryContainerTekram;
  }

  static Color get onPrimaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onPrimaryContainerTekram;
    }

    return Theme01FlavorsColorsLight.onPrimaryContainerTekram;
  }

  static Color get secondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.secondaryTekram;
    }

    return Theme01FlavorsColorsLight.secondaryTekram;
  }

  static Color get onSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onSecondaryTekram;
    }

    return Theme01FlavorsColorsLight.onSecondaryTekram;
  }

  static Color get secondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.secondaryContainerTekram;
    }

    return Theme01FlavorsColorsLight.secondaryContainerTekram;
  }

  static Color get onSecondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onSecondaryContainerTekram;
    }

    return Theme01FlavorsColorsLight.onSecondaryContainerTekram;
  }

  static Color get tertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.tertiaryTekram;
    }

    return Theme01FlavorsColorsLight.tertiaryTekram;
  }

  static Color get onTertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onTertiaryTekram;
    }

    return Theme01FlavorsColorsLight.onTertiaryTekram;
  }

  static Color get tertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.tertiaryContainerTekram;
    }

    return Theme01FlavorsColorsLight.tertiaryContainerTekram;
  }

  static Color get onTertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onTertiaryContainerTekram;
    }

    return Theme01FlavorsColorsLight.onTertiaryContainerTekram;
  }

  static Color get error {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.errorTekram;
    }

    return Theme01FlavorsColorsLight.errorTekram;
  }

  static Color get onError {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onErrorTekram;
    }

    return Theme01FlavorsColorsLight.onErrorTekram;
  }

  static Color get errorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.errorContainerTekram;
    }

    return Theme01FlavorsColorsLight.errorContainerTekram;
  }

  static Color get onErrorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onErrorContainerTekram;
    }

    return Theme01FlavorsColorsLight.onErrorContainerTekram;
  }

  static Color get surface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceTekram;
    }

    return Theme01FlavorsColorsLight.surfaceTekram;
  }

  static Color get onSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onSurfaceTekram;
    }

    return Theme01FlavorsColorsLight.onSurfaceTekram;
  }

  static Color get surfaceDim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceDimTekram;
    }

    return Theme01FlavorsColorsLight.surfaceDimTekram;
  }

  static Color get surfaceBright {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceBrightTekram;
    }

    return Theme01FlavorsColorsLight.surfaceBrightTekram;
  }

  static Color get surfaceContainerLowest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerLowestTekram;
    }

    return Theme01FlavorsColorsLight.surfaceContainerLowestTekram;
  }

  static Color get surfaceContainerLow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerLowTekram;
    }

    return Theme01FlavorsColorsLight.surfaceContainerLowTekram;
  }

  static Color get surfaceContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerTekram;
    }

    return Theme01FlavorsColorsLight.surfaceContainerTekram;
  }

  static Color get surfaceContainerHigh {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerHighTekram;
    }

    return Theme01FlavorsColorsLight.surfaceContainerHighTekram;
  }

  static Color get surfaceContainerHighest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerHighestTekram;
    }

    return Theme01FlavorsColorsLight.surfaceContainerHighestTekram;
  }

  static Color get onSurfaceVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onSurfaceVariantTekram;
    }

    return Theme01FlavorsColorsLight.onSurfaceVariantTekram;
  }

  static Color get outline {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.outlineTekram;
    }

    return Theme01FlavorsColorsLight.outlineTekram;
  }

  static Color get outlineVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.outlineVariantTekram;
    }

    return Theme01FlavorsColorsLight.outlineVariantTekram;
  }

  static Color get shadow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.shadowTekram;
    }

    return Theme01FlavorsColorsLight.shadowTekram;
  }

  static Color get scrim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.scrimTekram;
    }

    return Theme01FlavorsColorsLight.scrimTekram;
  }

  static Color get inverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.inverseSurfaceTekram;
    }

    return Theme01FlavorsColorsLight.inverseSurfaceTekram;
  }

  static Color get onInverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onInverseSurfaceTekram;
    }

    return Theme01FlavorsColorsLight.onInverseSurfaceTekram;
  }

  static Color get inversePrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.inversePrimaryTekram;
    }

    return Theme01FlavorsColorsLight.inversePrimaryTekram;
  }

  static Color get surfaceTint {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceTintTekram;
    }

    return Theme01FlavorsColorsLight.surfaceTintTekram;
  }
}
