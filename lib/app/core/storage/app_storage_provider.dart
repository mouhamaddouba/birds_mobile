import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/storage/app_storage.dart';

final appStorageProvider = Provider<AppStorage>(
  (ref) {
    return AppStorage.getInstance();
  },
);
