import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:birds_mobile/app/routing/app_router_routes.dart';

extension DosageTasksRouting on BuildContext {
  Future<dynamic> dosageTasksToDetails({
    required int taskId,
  }) {
    return pushNamed(
      AppRouterEnum.dosageTaskDetails.name,
      extra: {
        AppRouterKeys.id: taskId,
      },
    );
  }
}
