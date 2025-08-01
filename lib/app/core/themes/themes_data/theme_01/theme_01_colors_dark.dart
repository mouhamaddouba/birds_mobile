import 'dart:ui';
import 'package:bird_matching_app/app/core/env/enums/flavor_enum.dart';
import 'package:bird_matching_app/app/core/env/env_configs.dart';

import 'theme_01_flavors_colors_dark.dart';

abstract class Theme01ColorsDark {
  static Color get primary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.primaryBirds;
    }

    return Theme01FlavorsColorsDark.primaryBirds;
  }

  static Color get onPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onPrimaryBirds;
    }

    return Theme01FlavorsColorsDark.onPrimaryBirds;
  }

  static Color get primaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.primaryContainerBirds;
    }

    return Theme01FlavorsColorsDark.primaryContainerBirds;
  }

  static Color get onPrimaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onPrimaryContainerBirds;
    }

    return Theme01FlavorsColorsDark.onPrimaryContainerBirds;
  }

  static Color get secondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.secondaryBirds;
    }

    return Theme01FlavorsColorsDark.secondaryBirds;
  }

  static Color get onSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onSecondaryBirds;
    }

    return Theme01FlavorsColorsDark.onSecondaryBirds;
  }

  static Color get secondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.secondaryContainerBirds;
    }

    return Theme01FlavorsColorsDark.secondaryContainerBirds;
  }

  static Color get onSecondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onSecondaryContainerBirds;
    }

    return Theme01FlavorsColorsDark.onSecondaryContainerBirds;
  }

  static Color get tertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.tertiaryBirds;
    }

    return Theme01FlavorsColorsDark.tertiaryBirds;
  }

  static Color get onTertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onTertiaryBirds;
    }

    return Theme01FlavorsColorsDark.onTertiaryBirds;
  }

  static Color get tertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.tertiaryContainerBirds;
    }

    return Theme01FlavorsColorsDark.tertiaryContainerBirds;
  }

  static Color get onTertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onTertiaryContainerBirds;
    }

    return Theme01FlavorsColorsDark.onTertiaryContainerBirds;
  }

  static Color get error {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.errorBirds;
    }

    return Theme01FlavorsColorsDark.errorBirds;
  }

  static Color get onError {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onErrorBirds;
    }

    return Theme01FlavorsColorsDark.onErrorBirds;
  }

  static Color get errorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.errorContainerBirds;
    }

    return Theme01FlavorsColorsDark.errorContainerBirds;
  }

  static Color get onErrorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onErrorContainerBirds;
    }

    return Theme01FlavorsColorsDark.onErrorContainerBirds;
  }

  static Color get surface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceBirds;
    }

    return Theme01FlavorsColorsDark.surfaceBirds;
  }

  static Color get onSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onSurfaceBirds;
    }

    return Theme01FlavorsColorsDark.onSurfaceBirds;
  }

  static Color get surfaceDim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceDimBirds;
    }

    return Theme01FlavorsColorsDark.surfaceDimBirds;
  }

  static Color get surfaceBright {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceBrightBirds;
    }

    return Theme01FlavorsColorsDark.surfaceBrightBirds;
  }

  static Color get surfaceContainerLowest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerLowestBirds;
    }

    return Theme01FlavorsColorsDark.surfaceContainerLowestBirds;
  }

  static Color get surfaceContainerLow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerLowBirds;
    }

    return Theme01FlavorsColorsDark.surfaceContainerLowBirds;
  }

  static Color get surfaceContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerBirds;
    }

    return Theme01FlavorsColorsDark.surfaceContainerBirds;
  }

  static Color get surfaceContainerHigh {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerHighBirds;
    }

    return Theme01FlavorsColorsDark.surfaceContainerHighBirds;
  }

  static Color get surfaceContainerHighest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerHighestBirds;
    }

    return Theme01FlavorsColorsDark.surfaceContainerHighestBirds;
  }

  static Color get onSurfaceVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onSurfaceVariantBirds;
    }

    return Theme01FlavorsColorsDark.onSurfaceVariantBirds;
  }

  static Color get outline {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.outlineBirds;
    }

    return Theme01FlavorsColorsDark.outlineBirds;
  }

  static Color get outlineVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.outlineVariantBirds;
    }

    return Theme01FlavorsColorsDark.outlineVariantBirds;
  }

  static Color get shadow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.shadowBirds;
    }

    return Theme01FlavorsColorsDark.shadowBirds;
  }

  static Color get scrim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.scrimBirds;
    }

    return Theme01FlavorsColorsDark.scrimBirds;
  }

  static Color get inverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.inverseSurfaceBirds;
    }

    return Theme01FlavorsColorsDark.inverseSurfaceBirds;
  }

  static Color get onInverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onInverseSurfaceBirds;
    }

    return Theme01FlavorsColorsDark.onInverseSurfaceBirds;
  }

  static Color get inversePrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.inversePrimaryBirds;
    }

    return Theme01FlavorsColorsDark.inversePrimaryBirds;
  }

  static Color get surfaceTint {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceTintBirds;
    }

    return Theme01FlavorsColorsDark.surfaceTintBirds;
  }
}
