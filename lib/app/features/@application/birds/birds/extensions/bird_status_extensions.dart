import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:flutter/material.dart';

mixin Selectable {
  String get value;
  String get displayText;
}

enum BirdStatusExtension with Selectable {
  healthy,
  sick,
  sold,
  dead;

  @override
  String get displayText {
    switch (this) {
      case BirdStatusExtension.healthy:
        return 'Healthy';
      case BirdStatusExtension.sick:
        return 'Sick';
      case BirdStatusExtension.sold:
        return 'Sold';
      case BirdStatusExtension.dead:
        return 'Dead';
    }
  }

  @override
  String get value => toString().split('.').last;

  static BirdStatusExtension? fromString(String? status) {
    if (status == null) return null;
    try {
      return BirdStatusExtension.values.firstWhere(
        (e) => e.value.toLowerCase() == status.toLowerCase(),
        orElse: () => BirdStatusExtension.healthy,
      );
    } catch (e) {
      return null;
    }
  }
}

extension BirdStatusIconExtension on BirdStatusExtension {
  String get icon {
    switch (this) {
      case BirdStatusExtension.healthy:
        return AppAssets.healthy;
      case BirdStatusExtension.sick:
        return AppAssets.sick;
      case BirdStatusExtension.sold:
        return AppAssets.sold;
      case BirdStatusExtension.dead:
        return AppAssets.dead;
    }
  }
}

extension BirdStatusBackgroundColorExtension on BirdStatusExtension {
  Color get color {
    switch (this) {
      case BirdStatusExtension.healthy:
        return AppColors.green07.withValues(alpha: 0.2);
      case BirdStatusExtension.sick:
        return AppColors.orange02.withValues(alpha: 0.3);
      case BirdStatusExtension.sold:
        return AppColors.successLight.withValues(alpha: 0.3);
      case BirdStatusExtension.dead:
        return AppColors.gray03.withValues(alpha: 0.3);
    }
  }
}

extension BirdStatusTextColorExtension on BirdStatusExtension {
  Color get textColor {
    switch (this) {
      case BirdStatusExtension.healthy:
        return AppColors.green07;
      case BirdStatusExtension.sick:
        return AppColors.orange02;
      case BirdStatusExtension.sold:
        return AppColors.successLight;
      case BirdStatusExtension.dead:
        return AppColors.gray02;
    }
  }
}
