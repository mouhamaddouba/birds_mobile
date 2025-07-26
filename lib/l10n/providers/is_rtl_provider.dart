import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/l10n/app_localization.dart';

import 'locale_provider.dart';

final isRtlProvider = StateProvider<bool>(
  (ref) {
    final locale = ref.watch(
      localeProvider,
    );

    final rtlLanguagesCodes = [
      AppLocalization.arabicLang,
    ];

    return rtlLanguagesCodes.contains(
      locale.languageCode,
    );
  },
);
