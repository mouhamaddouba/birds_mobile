import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension NotificationsRouting on BuildContext {
  void toNotificationDetails({
    required int id,
  }) {
    pushNamed(
      AppRouterEnum.notificationDetails.name,
      extra: {
        AppRouterKeys.notificationId: id,
      },
    );
  }
}
