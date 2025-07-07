import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../data/repositories/notifications_repository_impl.dart';
import '../domain/repositories/notifications_repository.dart';
import 'notifications_remote_data_source_provider.dart';

final notificationsRepositoryProvider = Provider.autoDispose<NotificationsRepository>(
  (ref) {
    final notificationsRemoteDataSource = ref.read(
      notificationsRemoteDataSourceProvider,
    );

    return NotificationsRepositoryImpl(
      remoteDataSource: notificationsRemoteDataSource,
    );
  },
);
