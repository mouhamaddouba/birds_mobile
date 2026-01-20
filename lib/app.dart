import 'package:flutter/material.dart' hide Localizations;
import 'package:flutter/services.dart';
import 'package:get_time_ago/get_time_ago.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/env/env_configs.dart';
import 'package:birds_mobile/app/core/env/env_ui_configs.dart';
import 'package:birds_mobile/app/core/themes/providers/theme_data_tuple_provider.dart';
import 'package:birds_mobile/app/core/themes/providers/theme_mode_provider.dart';

import 'app/core/riverpod/riverpod_utils.dart';
import 'app/core/themes/providers/app_themes_provider.dart';
import 'app/core/themes/providers/is_dark_mode_provider.dart';
import 'app/global_widgets/app_blocking_loading_widget.dart';
import 'app/routing/app_router_provider.dart';
import 'l10n/localizations/app_localizations.dart';
import 'l10n/providers/locale_provider.dart';

class App extends ConsumerWidget {
  const App({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    RiverpodUtils.setRef(
      ref: ref,
    );

    final goRouter = ref.read(
      goRouterProvider,
    );

    final themeMode = ref.watch(
      themeModeProvider,
    );

    final themeDataTuple = ref.watch(
      themeDataTupleProvider,
    );

    final appThemes = ref.read(
      appThemesProvider,
    );

    final locale = ref.watch(
      localeProvider,
    );

    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    GetTimeAgo.setDefaultLocale(
      'ar',
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,

      restorationScopeId: '${EnvConfigs.currentFlavor}-app',

      // Routing
      routerConfig: goRouter,

      // Builder
      builder: (
        BuildContext context,
        Widget? child,
      ) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: appThemes.systemUiOverlayStyle(
            isDarkMode: isDarkMode,
            context: context,
          ),
          child: AppBlockingLoadingWidget(
            content: child,
          ),
        );
      },

      // Theme
      theme: themeDataTuple.value1,
      darkTheme: themeDataTuple.value2,
      themeMode: themeMode,

      // Locale
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,

      // Title
      onGenerateTitle: (
        BuildContext context,
      ) {
        return EnvUiConfigs.appName;
      },
    );
  }
}
