import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/storage/app_storage.dart';
import 'package:bird_matching_app/app/core/storage/app_storage_provider.dart';

final themeModeProvider = StateProvider<ThemeMode>(
  (ref) {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final isDarkMode = appStorage.read<bool>(
      key: AppStorageKeys.isDarkMode,
      defaultValue: false,
    );

    return isDarkMode ? ThemeMode.dark : ThemeMode.light;
  },
);
