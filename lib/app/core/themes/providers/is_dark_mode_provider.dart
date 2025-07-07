import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/themes/providers/theme_mode_provider.dart';

final isDarkModeProvider = StateProvider<bool>(
  (ref) {
    final themeMode = ref.watch(
      themeModeProvider,
    );

    return themeMode == ThemeMode.dark;
  },
);
