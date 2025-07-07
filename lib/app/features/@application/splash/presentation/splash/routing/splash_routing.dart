import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

extension SplashRouting on BuildContext {}

extension SplashRoutingRef on Ref {
  void splashToDashboard() {
    router.goNamed(
      AppRouterEnum.dashboard.name,
    );
  }

  void splashToLogin() {
    router.goNamed(
      AppRouterEnum.login.name,
    );
  }
}
