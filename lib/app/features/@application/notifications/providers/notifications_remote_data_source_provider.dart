import 'package:bird_matching_app/app/core/network/api_caller_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../auth/providers/auth_service_provider.dart';
import '../data/data_sources/notifications_remote_data_source.dart';

final notificationsRemoteDataSourceProvider = Provider.autoDispose<NotificationsRemoteDataSource>(
  (ref) {
    final apiCaller = ref.read(
      apiCallerProvider,
    );

    final authService = ref.read(
      authServiceProvider,
    );

    return NotificationsRemoteDataSourceImpl(
      apiCaller: apiCaller,
      authService: authService,
    );
  },
);
