import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/network/api_caller_provider.dart';
import 'package:bird_matching_app/app/features/@application/auth/providers/auth_service_provider.dart';

import '../data/data_sources/settings_remote_data_source.dart';

final settingsRemoteDataSourceProvider = Provider.autoDispose<SettingsRemoteDataSource>(
  (ref) {
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final authService = ref.read(
      authServiceProvider,
    );

    return SettingsRemoteDataSourceImpl(
      apiCaller: apiCaller,
      authService: authService,
    );
  },
);
