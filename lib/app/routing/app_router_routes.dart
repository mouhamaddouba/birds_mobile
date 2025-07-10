import 'package:bird_matching_app/app/features/@application/auth/presentation/forget_password/forget_password_page.dart';
import 'package:bird_matching_app/app/features/@application/auth/presentation/login/login_page.dart';
import 'package:bird_matching_app/app/features/@application/auth/presentation/register/register_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/@application/dashboard/presentation/dashboard/dashboard_page.dart';
import '../features/@application/splash/presentation/splash/splash_page.dart';

part 'app_router_enum.dart';

abstract class AppRouterRoutes {
  static final routes = [
    // Root
    GoRoute(
      path: AppRouterEnum.root.path,
      name: AppRouterEnum.root.name,
      redirect: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AppRouterEnum.splash.path;
      },
    ),

    // Splash
    GoRoute(
      path: AppRouterEnum.splash.path,
      name: AppRouterEnum.splash.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return SplashPage();
      },
    ),

    // Login
    GoRoute(
      path: AppRouterEnum.login.path,
      name: AppRouterEnum.login.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return LoginPage();
      },
    ),

    // Register
    GoRoute(
      path: AppRouterEnum.register.path,
      name: AppRouterEnum.register.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return RegisterPage();
      },
    ),

    // Forget Password
    GoRoute(
      path: AppRouterEnum.forgetPassword.path,
      name: AppRouterEnum.forgetPassword.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return ForgetPasswordPage();
      },
    ),

    // Dashboard
    GoRoute(
      path: AppRouterEnum.dashboard.path,
      name: AppRouterEnum.dashboard.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return DashboardPage();
      },
    ),
  ];
}
