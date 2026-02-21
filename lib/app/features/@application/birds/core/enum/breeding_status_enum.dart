import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';

enum BreedingStatusEnum {
  inProgress(key: 'in_progress'),
  successful(key: 'successful'),
  failed(key: 'failed'),
  fertilityProblems(key: 'fertility_problems'),
  henNotLaying(key: 'hen_not_laying'),
  cockNotFilling(key: 'cock_not_filling'),
  abandoned(key: 'abandoned'),
  swapped(key: 'swapped'),
  fostered(key: 'fostered'),
  none(key: 'none');

  final String key;

  const BreedingStatusEnum({
    required this.key,
  });

  factory BreedingStatusEnum.fromKey(String key) =>
      BreedingStatusEnum.values.firstWhereOrNull(
        (element) => element.key == key,
      ) ??
      none;

  static List<BreedingStatusEnum> get types => [
        inProgress,
        successful,
        failed,
        fertilityProblems,
        henNotLaying,
        cockNotFilling,
        abandoned,
        swapped,
        fostered,
      ];

  Color get color {
    switch (this) {
      case BreedingStatusEnum.inProgress:
        return AppColors.orange01; // Yellow/Orange
      case BreedingStatusEnum.successful:
        return AppColors.green05; // Green
      case BreedingStatusEnum.failed:
      case BreedingStatusEnum.fertilityProblems:
      case BreedingStatusEnum.henNotLaying:
      case BreedingStatusEnum.cockNotFilling:
      case BreedingStatusEnum.abandoned:
        return AppColors.red05; // Red
      case BreedingStatusEnum.swapped:
      case BreedingStatusEnum.fostered:
        return AppColors.blue; // Blue
      case BreedingStatusEnum.none:
      default:
        return AppColors.gray05; // Grey
    }
  }

  Color get textColor {
    switch (this) {
      case BreedingStatusEnum.inProgress:
        return AppColors.white01;
      case BreedingStatusEnum.successful:
        return AppColors.white01;
      case BreedingStatusEnum.failed:
      case BreedingStatusEnum.fertilityProblems:
      case BreedingStatusEnum.henNotLaying:
      case BreedingStatusEnum.cockNotFilling:
      case BreedingStatusEnum.abandoned:
        return AppColors.white01;
      case BreedingStatusEnum.swapped:
      case BreedingStatusEnum.fostered:
        return AppColors.white01;
      case BreedingStatusEnum.none:
      default:
        return AppColors.black01;
    }
  }
}
