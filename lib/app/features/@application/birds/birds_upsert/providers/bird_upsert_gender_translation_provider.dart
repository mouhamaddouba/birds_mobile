import 'package:bird_matching_app/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/gender_enum.dart';

final birdUpsertGenderTranslationProvider = Provider.family.autoDispose<String, String>(
  (ref, key) {
    final localization = ref.watch(
      appLocalizationsProvider,
    );

    final words = {
      GenderEnum.hex.key: localization.hex,
      GenderEnum.cock.key: localization.cock,
    };

    return words[key] ?? '';
  },
);
