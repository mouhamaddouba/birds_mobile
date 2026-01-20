import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';

final appAssetsProvider = Provider<AppAssets>(
  (ref) {
    return AppAssets.getInstance();
  },
);
