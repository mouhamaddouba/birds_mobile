import 'package:birds_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/enum/foster_schedule_status_enum.dart';

final fosterScheduleStatusTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      FosterScheduleStatusEnum.available.key: localization.availableStatus,
      FosterScheduleStatusEnum.tooOld.key: localization.tooOld,
      FosterScheduleStatusEnum.noEggData.key: localization.noEggDataStatus,
    };

    return words[key] ?? '';
  },
);
