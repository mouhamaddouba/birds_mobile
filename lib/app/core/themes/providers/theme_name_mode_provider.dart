import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/themes/providers/is_dark_mode_provider.dart';

import '../../values/constants/app_constants.dart';
import 'theme_name_provider.dart';

final themeNameModeProvider = StateProvider<String>(
  (ref) {
    final themeName = ref.watch(
      themeNameProvider,
    );

    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    final themeModeName = isDarkMode ? AppConstants.darkMode : AppConstants.lightMode;

    return '${themeName}_$themeModeName';
  },
);
