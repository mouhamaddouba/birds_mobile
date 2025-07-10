import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/env/env_configs.dart';
import 'package:bird_matching_app/app/core/env/env_configs_keys.dart';

import 'app.dart';
import 'app/core/values/constants/app_constants.dart';
import 'observers/providers_observers.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(
    widgetsBinding: widgetsBinding,
  );

  await _initializeEnvironment();

  // Remove # from url in browser
  usePathUrlStrategy();

  await _initStorage();

  // NoScreenshot.instance.screenshotOff();

  FlutterNativeSplash.remove();

  runApp(
    ProviderScope(
      observers: [
        ProvidersObservers(),
      ],
      child: const App(),
    ),
  );
}

Future<void> _initStorage() async {
  await GetStorage.init(
    AppConstants.storageToken,
  );
}

Future<void> _initializeEnvironment() async {
  const flavor = String.fromEnvironment(
    EnvConfigsKeys.flavor,
  );

  const env = String.fromEnvironment(
    EnvConfigsKeys.env,
  );

  EnvConfigs.initialize(
    currentFlavor: flavor,
    currentEnv: env,
  );
}
