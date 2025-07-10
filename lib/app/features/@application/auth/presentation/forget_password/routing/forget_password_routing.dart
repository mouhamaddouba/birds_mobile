import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

extension ForgetPasswordRouting on BuildContext {
  void forgetPasswordToLogin() {
    pushReplacementNamed(
      AppRouterEnum.login.name,
    );
  }
}
