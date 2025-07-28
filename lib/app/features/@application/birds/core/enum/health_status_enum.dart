import 'package:collection/collection.dart';

enum HealthStatusEnum {
  healthy(
    key: 'Healthy',
  ),
  sick(
    key: 'Sick',
  ),
  dead(
    key: 'Dead',
  ),
  sold(
    key: 'Sold',
  ),
  none(
    key: 'none',
  ),
  ;

  final String key;

  const HealthStatusEnum({
    required this.key,
  });

  factory HealthStatusEnum.fromKey(
    String key,
  ) =>
      HealthStatusEnum.values.firstWhereOrNull(
        (element) => element.key == key,
      ) ??
      none;

  static List<HealthStatusEnum> get types => [
        healthy,
        sick,
        dead,
        sold,
      ];
}
