import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/storage/app_storage.dart';
import 'package:bird_matching_app/app/core/themes/providers/theme_mode_provider.dart';
import 'package:bird_matching_app/app/core/themes/providers/theme_name_provider.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';

part 'app_themes_keys.dart';

@immutable
class AppThemes {
  static AppThemes? _instance;

  final Ref ref;
  final AppStorage appStorage;

  const AppThemes._({
    required this.appStorage,
    required this.ref,
  });

  static AppThemes getInstance({
    required Ref ref,
    required AppStorage appStorage,
  }) {
    _instance ??= AppThemes._(
      ref: ref,
      appStorage: appStorage,
    );

    return _instance!;
  }

  SystemUiOverlayStyle systemUiOverlayStyle({
    required bool isDarkMode,
    required BuildContext context,
  }) {
    return SystemUiOverlayStyle(
      statusBarColor: isDarkMode ? AppColors.transparent : AppColors.transparent,
      statusBarBrightness: isDarkMode ? Brightness.dark : Brightness.light,
      statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark,
      systemStatusBarContrastEnforced: false,
      systemNavigationBarColor: AppColors.black00, // context.theme.colorScheme.primary,
      systemNavigationBarDividerColor: AppColors.black00, // context.theme.colorScheme.primary,
      systemNavigationBarIconBrightness: isDarkMode ? Brightness.light : Brightness.light,
      systemNavigationBarContrastEnforced: true,
    );
  }

  Future<void> changeTheme({
    required String themeName,
    required ThemeMode themeMode,
  }) async {
    await appStorage.write(
      key: AppStorageKeys.themeName,
      value: themeName,
    );

    final isDarkMode = themeMode == ThemeMode.dark;

    await appStorage.write(
      key: AppStorageKeys.isDarkMode,
      value: isDarkMode,
    );

    ref
        .read(
          themeNameProvider.notifier,
        )
        .state = themeName;

    ref
        .read(
          themeModeProvider.notifier,
        )
        .state = themeMode;
  }
}
