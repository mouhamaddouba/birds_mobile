import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

import '../../model/vaccine.dart';

extension VaccineRouting on BuildContext {
  Future<dynamic> vaccineToVaccineUpsert({
    required Vaccine? vaccine,
    required List<VaccineType> vaccineTypes,
  }) async {
    return pushNamed(
      AppRouterEnum.vaccineUpsert.name,
      extra: {
        AppRouterKeys.vaccine: vaccine,
        AppRouterKeys.vaccineTypes: vaccineTypes,
      },
    );
  }
}
