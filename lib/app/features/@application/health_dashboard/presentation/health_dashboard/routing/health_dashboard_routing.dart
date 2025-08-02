import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

import '../../../../preventions/models/prevention.dart';
import '../../../../vaccines/presentaion/model/vaccine.dart';

extension HealthDashboardRouting on BuildContext {
  Future<dynamic> healthDashboardToVaccineUpsert({
    required Vaccine? vaccine,
  }) async {
    return pushNamed(
      AppRouterEnum.vaccineUpsert.name,
      extra: {
        AppRouterKeys.vaccine: vaccine,
      },
    );
  }

  Future<dynamic> healthDashboardToVaccines() async {
    return pushNamed(
      AppRouterEnum.vaccines.name,
    );
  }

  Future<dynamic> healthDashboardToPreventionUpsert({
    required Prevention? prevention,
  }) {
    return pushNamed(
      AppRouterEnum.preventionUpsert.name,
      extra: {
        AppRouterKeys.prevention: prevention,
      },
    );
  }

  Future<dynamic> healthDashboardToPreventions() async {
    return pushNamed(
      AppRouterEnum.preventions.name,
    );
  }
}
