import 'package:bird_matching_app/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/gender_enum.dart';
import '../../core/enum/health_status_enum.dart';

final birdUpsertHealthStatusTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      HealthStatusEnum.healthy.key: localization.healthy,
      HealthStatusEnum.sick.key: localization.sick,
      HealthStatusEnum.dead.key: localization.dead,
      HealthStatusEnum.sold.key: localization.sold,
    };

    return words[key] ?? '';
  },


);
