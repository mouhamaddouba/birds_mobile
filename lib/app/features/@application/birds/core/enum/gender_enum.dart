import 'package:collection/collection.dart';

enum GenderEnum {
  hex(
    key: 'Hex',
  ),
  cock(
    key: 'Cock',
  ),
  none(
    key: 'none',
  ),
  ;

  final String key;

  const GenderEnum({
    required this.key,
  });

  factory GenderEnum.fromKey(
    String key,
  ) =>
      GenderEnum.values.firstWhereOrNull(
        (element) => element.key == key,
      ) ??
      none;

  static List<GenderEnum> get types => [
        hex,
        cock,
      ];
}
