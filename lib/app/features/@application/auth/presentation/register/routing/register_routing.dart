import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

extension RegisterRoutingRef on Ref {
  void toDashboard() {
    router.goNamed(
      AppRouterEnum.dashboard.name,
    );
  }
}

extension RegisterRouting on BuildContext {
  void registerToLogin() {
    pushNamed(
      AppRouterEnum.login.name,
    );
  }
}
