import 'package:birds_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/frequency_enum.dart';

final frequencyTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      FrequencyEnum.none.key: localization.selectFrequency,
      FrequencyEnum.daily.key: localization.frequencyDaily,
      FrequencyEnum.bidaily.key: localization.frequencyBiDaily,
      FrequencyEnum.weekly.key: localization.frequencyWeekly,
      FrequencyEnum.biweekly.key: localization.frequencyBiWeekly,
      FrequencyEnum.monthly.key: localization.frequencyMonthly,
      FrequencyEnum.bimonthly.key: localization.frequencyBiMonthly,
      FrequencyEnum.halfYear.key: localization.frequencyHalfYear,
      FrequencyEnum.yearly.key: localization.frequencyYearly,
    };

    return words[key] ?? '';
  },
);
