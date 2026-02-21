import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';

enum FosterScheduleStatusEnum {
  available(key: 'available'),
  tooOld(key: 'too_old'),
  noEggData(key: 'no_egg_data'),
  none(key: 'none');

  final String key;

  const FosterScheduleStatusEnum({
    required this.key,
  });

  factory FosterScheduleStatusEnum.fromKey(String? key) =>
      FosterScheduleStatusEnum.values.firstWhereOrNull(
        (element) => element.key == key,
      ) ??
      none;

  static List<FosterScheduleStatusEnum> get types => [
        available,
        tooOld,
        noEggData,
      ];

  Color get color {
    switch (this) {
      case FosterScheduleStatusEnum.available:
        return AppColors.green02; // Available Color
      case FosterScheduleStatusEnum.tooOld:
        return AppColors.red01; // Too Old Color
      case FosterScheduleStatusEnum.noEggData:
        return AppColors.gray05; // No Data Color
      case FosterScheduleStatusEnum.none:
        return AppColors.gray05; // Grey
    }
  }

  Color get textColor {
    switch (this) {
      case FosterScheduleStatusEnum.available:
        return AppColors.green05;
      case FosterScheduleStatusEnum.tooOld:
        return AppColors.red04;
      case FosterScheduleStatusEnum.noEggData:
        return AppColors.black01;
      case FosterScheduleStatusEnum.none:
        return AppColors.black01;
    }
  }
}
