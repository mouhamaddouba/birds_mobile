import 'dart:ui';
import 'package:bird_matching_app/app/core/env/enums/flavor_enum.dart';
import 'package:bird_matching_app/app/core/env/env_configs.dart';

import 'theme_01_flavors_colors_dark.dart';

abstract class Theme01ColorsDark {
  static Color get primary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.primaryTekram;
    }

    return Theme01FlavorsColorsDark.primaryTekram;
  }

  static Color get onPrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onPrimaryTekram;
    }

    return Theme01FlavorsColorsDark.onPrimaryTekram;
  }

  static Color get primaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.primaryContainerTekram;
    }

    return Theme01FlavorsColorsDark.primaryContainerTekram;
  }

  static Color get onPrimaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onPrimaryContainerTekram;
    }

    return Theme01FlavorsColorsDark.onPrimaryContainerTekram;
  }

  static Color get secondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.secondaryTekram;
    }

    return Theme01FlavorsColorsDark.secondaryTekram;
  }

  static Color get onSecondary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onSecondaryTekram;
    }

    return Theme01FlavorsColorsDark.onSecondaryTekram;
  }

  static Color get secondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.secondaryContainerTekram;
    }

    return Theme01FlavorsColorsDark.secondaryContainerTekram;
  }

  static Color get onSecondaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onSecondaryContainerTekram;
    }

    return Theme01FlavorsColorsDark.onSecondaryContainerTekram;
  }

  static Color get tertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.tertiaryTekram;
    }

    return Theme01FlavorsColorsDark.tertiaryTekram;
  }

  static Color get onTertiary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onTertiaryTekram;
    }

    return Theme01FlavorsColorsDark.onTertiaryTekram;
  }

  static Color get tertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.tertiaryContainerTekram;
    }

    return Theme01FlavorsColorsDark.tertiaryContainerTekram;
  }

  static Color get onTertiaryContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onTertiaryContainerTekram;
    }

    return Theme01FlavorsColorsDark.onTertiaryContainerTekram;
  }

  static Color get error {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.errorTekram;
    }

    return Theme01FlavorsColorsDark.errorTekram;
  }

  static Color get onError {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onErrorTekram;
    }

    return Theme01FlavorsColorsDark.onErrorTekram;
  }

  static Color get errorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.errorContainerTekram;
    }

    return Theme01FlavorsColorsDark.errorContainerTekram;
  }

  static Color get onErrorContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onErrorContainerTekram;
    }

    return Theme01FlavorsColorsDark.onErrorContainerTekram;
  }

  static Color get surface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceTekram;
    }

    return Theme01FlavorsColorsDark.surfaceTekram;
  }

  static Color get onSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onSurfaceTekram;
    }

    return Theme01FlavorsColorsDark.onSurfaceTekram;
  }

  static Color get surfaceDim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceDimTekram;
    }

    return Theme01FlavorsColorsDark.surfaceDimTekram;
  }

  static Color get surfaceBright {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceBrightTekram;
    }

    return Theme01FlavorsColorsDark.surfaceBrightTekram;
  }

  static Color get surfaceContainerLowest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerLowestTekram;
    }

    return Theme01FlavorsColorsDark.surfaceContainerLowestTekram;
  }

  static Color get surfaceContainerLow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerLowTekram;
    }

    return Theme01FlavorsColorsDark.surfaceContainerLowTekram;
  }

  static Color get surfaceContainer {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerTekram;
    }

    return Theme01FlavorsColorsDark.surfaceContainerTekram;
  }

  static Color get surfaceContainerHigh {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerHighTekram;
    }

    return Theme01FlavorsColorsDark.surfaceContainerHighTekram;
  }

  static Color get surfaceContainerHighest {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceContainerHighestTekram;
    }

    return Theme01FlavorsColorsDark.surfaceContainerHighestTekram;
  }

  static Color get onSurfaceVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onSurfaceVariantTekram;
    }

    return Theme01FlavorsColorsDark.onSurfaceVariantTekram;
  }

  static Color get outline {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.outlineTekram;
    }

    return Theme01FlavorsColorsDark.outlineTekram;
  }

  static Color get outlineVariant {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.outlineVariantTekram;
    }

    return Theme01FlavorsColorsDark.outlineVariantTekram;
  }

  static Color get shadow {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.shadowTekram;
    }

    return Theme01FlavorsColorsDark.shadowTekram;
  }

  static Color get scrim {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.scrimTekram;
    }

    return Theme01FlavorsColorsDark.scrimTekram;
  }

  static Color get inverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.inverseSurfaceTekram;
    }

    return Theme01FlavorsColorsDark.inverseSurfaceTekram;
  }

  static Color get onInverseSurface {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.onInverseSurfaceTekram;
    }

    return Theme01FlavorsColorsDark.onInverseSurfaceTekram;
  }

  static Color get inversePrimary {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.inversePrimaryTekram;
    }

    return Theme01FlavorsColorsDark.inversePrimaryTekram;
  }

  static Color get surfaceTint {
    final flavor = EnvConfigs.currentFlavor.toFlavorEnum;

    if (flavor == FlavorEnum.birds) {
      return Theme01FlavorsColorsDark.surfaceTintTekram;
    }

    return Theme01FlavorsColorsDark.surfaceTintTekram;
  }
}
