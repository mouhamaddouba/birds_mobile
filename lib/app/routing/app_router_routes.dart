import 'package:bird_matching_app/app/features/@application/login/presentation/forget_password/forget_password_page.dart';
import 'package:bird_matching_app/app/features/@application/login/presentation/register/register_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/product_upsert/product_upsert_page.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/product_upsert/providers/product_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/features/models/order.dart';
import 'package:bird_matching_app/app/features/models/product.dart';
import 'package:bird_matching_app/app/features/models/transfer_order..dart';

import '../features/@application/account/presentation/account_update/account_update_page.dart';
import '../features/@application/account/presentation/password_update/password_update_page.dart';
import '../features/@application/app/presentation/app_about/app_about_page.dart';
import '../features/@application/app/presentation/app_contact/app_contact_page.dart';
import '../features/@application/app/presentation/app_privacy/app_privacy_page.dart';
import '../features/@application/dashboard/presentation/dashboard/dashboard_page.dart';
import '../features/@application/login/presentation/login/login_page.dart';
import '../features/@application/notifications/presentation/notifications/notifications_page.dart';
import '../features/@application/notifications/presentation/notifications_details/notification_details_page.dart';
import '../features/@application/products/presentation/product_details/product_details_controller.dart';
import '../features/@application/products/presentation/product_details/product_details_page.dart';
import '../features/@application/products/presentation/product_details/providers/product_details_controller_provider.dart';
import '../features/@application/products/presentation/product_upsert/product_upsert_controller.dart';
import '../features/@application/splash/presentation/splash/splash_page.dart';
import '../features/models/order_item.dart';
import 'app_router_keys.dart';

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

    // ProductUpsert
    GoRoute(
      path: AppRouterEnum.productUpsert.path,
      name: AppRouterEnum.productUpsert.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final product = extra[AppRouterKeys.product] as Product?;
          final order = extra[AppRouterKeys.order] as Order?;
          final transferOrder = extra[AppRouterKeys.transferOrder] as TransferOrder?;

          return ProviderScope(
            overrides: [
              productUpsertControllerProvider.overrideWith(
                () => ProductUpsertController(),
              ),
            ],
            child: ProductUpsertPage(
              product: product,
              order: order,
              transferOrder: transferOrder,
            ),
          );
        }

        return Placeholder();
      },
    ),

    // Notifications
    GoRoute(
      path: AppRouterEnum.notifications.path,
      name: AppRouterEnum.notifications.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return const NotificationsPage();
      },
    ),

    // Notifications details
    GoRoute(
      path: AppRouterEnum.notificationDetails.path,
      name: AppRouterEnum.notificationDetails.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final id = extra[AppRouterKeys.notificationId] as int;

          return NotificationDetailsPage(
            id: id,
          );
        }

        return Placeholder();
      },
    ),

    // ProductDetails
    GoRoute(
      path: AppRouterEnum.productDetails.path,
      name: AppRouterEnum.productDetails.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final productId = extra[AppRouterKeys.productId] as int?;
          final product = extra[AppRouterKeys.product] as Product?;
          final order = extra[AppRouterKeys.order] as Order?;
          final orderItem = extra[AppRouterKeys.orderItem] as OrderItem?;
          final transferOrder = extra[AppRouterKeys.transferOrder] as TransferOrder?;
          final quantity = extra[AppRouterKeys.quantity] as int?;

          return ProviderScope(
            overrides: [
              productDetailsControllerProvider.overrideWith(
                () => ProductDetailsController(),
              ),
            ],
            child: ProductDetailsPage(
              productId: productId ?? -1,
              product: product,
              order: order,
              orderItem: orderItem,
              transferOrder: transferOrder,
              quantity: quantity ?? 1,
            ),
          );
        }

        return Placeholder();
      },
    ),

    // AccountUpdate
    GoRoute(
      path: AppRouterEnum.accountUpdate.path,
      name: AppRouterEnum.accountUpdate.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AccountUpdatePage();
      },
    ),

    // PasswordUpdate
    GoRoute(
      path: AppRouterEnum.passwordUpdate.path,
      name: AppRouterEnum.passwordUpdate.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return PasswordUpdatePage();
      },
    ),

    // AppAbout
    GoRoute(
      path: AppRouterEnum.appAbout.path,
      name: AppRouterEnum.appAbout.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AppAboutPage();
      },
    ),

    // AppPrivacy
    GoRoute(
      path: AppRouterEnum.appPrivacy.path,
      name: AppRouterEnum.appPrivacy.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AppPrivacyPage();
      },
    ),

    // AppContact
    GoRoute(
      path: AppRouterEnum.appContact.path,
      name: AppRouterEnum.appContact.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AppContactPage();
      },
    ),
  ];
}
