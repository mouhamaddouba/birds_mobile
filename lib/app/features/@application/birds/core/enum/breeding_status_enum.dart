import 'package:collection/collection.dart';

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
}
