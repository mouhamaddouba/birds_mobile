import 'package:bird_matching_app/l10n/app_localization.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../app/core/storage/app_storage.dart';
import '../../app/core/storage/app_storage_provider.dart';

final localeNameProvider = StateProvider<String>(
  (ref) {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final locale = appStorage.read<String>(
      key: AppStorageKeys.localeKey,
      defaultValue: AppLocalization.arabicLocale,
    );

    return locale;
  },
);
