import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/storage/app_storage.dart';

final appStorageProvider = Provider<AppStorage>(
  (ref) {
    return AppStorage.getInstance();
  },
);
