import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

import '../../../models/prevention.dart';

extension PreventionsRouting on BuildContext {
  Future<dynamic> preventionsToPreventionUpsert({
    required List<PreventionType> preventionTypes,
    required Prevention? prevention,
  }) {
    return pushNamed(
      AppRouterEnum.preventionUpsert.name,
      extra: {
        AppRouterKeys.preventionTypes: preventionTypes,
        AppRouterKeys.prevention: prevention,
      },
    );
  }
}
