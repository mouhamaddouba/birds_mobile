import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

extension DashboardRouting on Ref {
  void dashboardToSplash() {
    router.goNamed(
      AppRouterEnum.splash.name,
    );
  }

  void dashboardToLogin() {
    router.goNamed(
      AppRouterEnum.login.name,
    );
  }
}
