import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/themes/providers/is_dark_mode_provider.dart';

import '../../values/constants/app_constants.dart';

final themeModeNameProvider = StateProvider<String>(
  (ref) {
    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    final themeModeName = isDarkMode ? AppConstants.darkMode : AppConstants.lightMode;

    return themeModeName;
  },
);
