import 'package:collection/collection.dart';

enum FrequencyEnum {
  none(key: ''),
  daily(key: 'daily'),
  bidaily(key: 'bidaily'),
  weekly(key: 'weekly'),
  biweekly(key: 'biweekly'),
  monthly(key: 'monthly'),
  bimonthly(key: 'bimonthly'),
  halfYear(key: 'half_year'),
  yearly(key: 'yearly');

  final String key;

  const FrequencyEnum({
    required this.key,
  });

  factory FrequencyEnum.fromKey(String key) =>
      FrequencyEnum.values.firstWhereOrNull(
        (element) => element.key == key,
      ) ??
      none;

  static List<FrequencyEnum> get types => [
        daily,
        bidaily,
        weekly,
        biweekly,
        monthly,
        bimonthly,
        halfYear,
        yearly,
      ];
}
