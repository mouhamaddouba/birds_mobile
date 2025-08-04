import 'dart:ui';

import 'package:bird_matching_app/app/core/env/enums/flavor_enum.dart';
import 'package:bird_matching_app/app/core/env/env_configs.dart';
import 'package:bird_matching_app/app/core/themes/themes_data/theme_01/theme_01_flavors_colors_light.dart';

abstract class Theme01ColorsLight {
  static Color get primary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.primaryBirds;
    }

    return Theme01FlavorsColorsLight.primaryBirds;
  }

  static Color get onPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onPrimaryBirds;
    }

    return Theme01FlavorsColorsLight.onPrimaryBirds;
  }

  static Color get primaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.primaryContainerBirds;
    }

    return Theme01FlavorsColorsLight.primaryContainerBirds;
  }

  static Color get onPrimaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onPrimaryContainerBirds;
    }

    return Theme01FlavorsColorsLight.onPrimaryContainerBirds;
  }

  static Color get secondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.secondaryBirds;
    }

    return Theme01FlavorsColorsLight.secondaryBirds;
  }

  static Color get onSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onSecondaryBirds;
    }

    return Theme01FlavorsColorsLight.onSecondaryBirds;
  }

  static Color get secondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.secondaryContainerBirds;
    }

    return Theme01FlavorsColorsLight.secondaryContainerBirds;
  }

  static Color get onSecondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onSecondaryContainerBirds;
    }

    return Theme01FlavorsColorsLight.onSecondaryContainerBirds;
  }

  static Color get tertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.tertiaryBirds;
    }

    return Theme01FlavorsColorsLight.tertiaryBirds;
  }

  static Color get onTertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onTertiaryBirds;
    }

    return Theme01FlavorsColorsLight.onTertiaryBirds;
  }

  static Color get tertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.tertiaryContainerBirds;
    }

    return Theme01FlavorsColorsLight.tertiaryContainerBirds;
  }

  static Color get onTertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onTertiaryContainerBirds;
    }

    return Theme01FlavorsColorsLight.onTertiaryContainerBirds;
  }

  static Color get error {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.errorBirds;
    }

    return Theme01FlavorsColorsLight.errorBirds;
  }

  static Color get onError {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onErrorBirds;
    }

    return Theme01FlavorsColorsLight.onErrorBirds;
  }

  static Color get errorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.errorContainerBirds;
    }

    return Theme01FlavorsColorsLight.errorContainerBirds;
  }

  static Color get onErrorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onErrorContainerBirds;
    }

    return Theme01FlavorsColorsLight.onErrorContainerBirds;
  }

  static Color get surface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceBirds;
    }

    return Theme01FlavorsColorsLight.surfaceBirds;
  }

  static Color get onSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onSurfaceBirds;
    }

    return Theme01FlavorsColorsLight.onSurfaceBirds;
  }

  static Color get surfaceDim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceDimBirds;
    }

    return Theme01FlavorsColorsLight.surfaceDimBirds;
  }

  static Color get surfaceBright {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceBrightBirds;
    }

    return Theme01FlavorsColorsLight.surfaceBrightBirds;
  }

  static Color get surfaceContainerLowest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerLowestBirds;
    }

    return Theme01FlavorsColorsLight.surfaceContainerLowestBirds;
  }

  static Color get surfaceContainerLow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerLowBirds;
    }

    return Theme01FlavorsColorsLight.surfaceContainerLowBirds;
  }

  static Color get surfaceContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerBirds;
    }

    return Theme01FlavorsColorsLight.surfaceContainerBirds;
  }

  static Color get surfaceContainerHigh {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerHighBirds;
    }

    return Theme01FlavorsColorsLight.surfaceContainerHighBirds;
  }

  static Color get surfaceContainerHighest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceContainerHighestBirds;
    }

    return Theme01FlavorsColorsLight.surfaceContainerHighestBirds;
  }

  static Color get onSurfaceVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onSurfaceVariantBirds;
    }

    return Theme01FlavorsColorsLight.onSurfaceVariantBirds;
  }

  static Color get outline {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.outlineBirds;
    }

    return Theme01FlavorsColorsLight.outlineBirds;
  }

  static Color get outlineVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.outlineVariantBirds;
    }

    return Theme01FlavorsColorsLight.outlineVariantBirds;
  }

  static Color get shadow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.shadowBirds;
    }

    return Theme01FlavorsColorsLight.shadowBirds;
  }

  static Color get scrim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.scrimBirds;
    }

    return Theme01FlavorsColorsLight.scrimBirds;
  }

  static Color get inverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.inverseSurfaceBirds;
    }

    return Theme01FlavorsColorsLight.inverseSurfaceBirds;
  }

  static Color get onInverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.onInverseSurfaceBirds;
    }

    return Theme01FlavorsColorsLight.onInverseSurfaceBirds;
  }

  static Color get inversePrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.inversePrimaryBirds;
    }

    return Theme01FlavorsColorsLight.inversePrimaryBirds;
  }

  static Color get surfaceTint {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsLight.surfaceTintBirds;
    }

    return Theme01FlavorsColorsLight.surfaceTintBirds;
  }
}
