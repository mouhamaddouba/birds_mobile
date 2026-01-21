import 'package:birds_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/breeding_status_enum.dart';

final breedingStatusTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      BreedingStatusEnum.inProgress.key: localization.breedingStatusInProgress,
      BreedingStatusEnum.successful.key: localization.breedingStatusSuccessful,
      BreedingStatusEnum.failed.key: localization.breedingStatusFailed,
      BreedingStatusEnum.fertilityProblems.key: localization.breedingStatusFertilityProblems,
      BreedingStatusEnum.henNotLaying.key: localization.breedingStatusHenNotLaying,
      BreedingStatusEnum.cockNotFilling.key: localization.breedingStatusCockNotFilling,
      BreedingStatusEnum.abandoned.key: localization.breedingStatusAbandoned,
      BreedingStatusEnum.swapped.key: localization.breedingStatusSwapped,
      BreedingStatusEnum.fostered.key: localization.breedingStatusFostered,
    };

    return words[key] ?? '';
  },
);
