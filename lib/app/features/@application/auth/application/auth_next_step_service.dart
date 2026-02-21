import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/ref_extensions.dart';
import 'package:birds_mobile/app/core/extensions/object_extensions.dart';
import 'package:birds_mobile/app/routing/app_router_routes.dart';

import '../../../../core/error/failures.dart';
import '../../settings/providers/settings_service_provider.dart';
import '../providers/auth_service_provider.dart';

class AuthNextStepService {
  final Ref ref;

  AuthNextStepService({
    required this.ref,
  });

  Future<void> process({
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
    ) onFailure,
  }) async {
    final authService = ref.read(
      authServiceProvider,
    );

    final isLoggedIn = authService.isLoggedIn;

    if (!isLoggedIn) {
      ref.router.goNamed(
        AppRouterEnum.login.name,
      );

      return;
    }

    ///region Settings

    // final settingsService = ref.read(
    //   settingsServiceProvider,
    // );
    // await settingsService.prepareGeneral(
    //   onFailure: (Failure failure) async {
    //     // Log failure but don't block navigation
    //     failure.message.log();
    //   },
    //   onSuccess: () async {},
    // );

    ///endregion Settings

    onSuccess();
  }
}
