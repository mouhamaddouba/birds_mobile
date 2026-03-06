import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'locale_name_provider.dart';

final localeNameForApiProvider = StateProvider<String>(
  (ref) {
    final localName = ref.watch(
      localeNameProvider,
    );

    return localName.replaceAll(
      '_',
      '-',
    );
  },
);
