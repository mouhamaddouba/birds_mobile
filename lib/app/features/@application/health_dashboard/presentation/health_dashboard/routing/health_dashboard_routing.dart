import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:birds_mobile/app/routing/app_router_routes.dart';

import '../../../../diseases/models/disease.dart';
import '../../../../preventions/models/prevention.dart';
import '../../../../vaccines/presentaion/model/vaccine.dart';

extension HealthDashboardRouting on BuildContext {
  Future<dynamic> healthDashboardToVaccineUpsert({
    required List<VaccineType> vaccineTypes,
    required Vaccine? vaccine,
  }) async {
    return pushNamed(
      AppRouterEnum.vaccineUpsert.name,
      extra: {
        AppRouterKeys.vaccineTypes: vaccineTypes,
        AppRouterKeys.vaccine: vaccine,
      },
    );
  }

  Future<dynamic> healthDashboardToVaccines() async {
    return pushNamed(
      AppRouterEnum.vaccines.name,
      extra: {
        AppRouterKeys.bird: null,
      },
    );
  }

  Future<dynamic> healthDashboardToPreventionUpsert({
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

  Future<dynamic> healthDashboardToPreventions() async {
    return pushNamed(
      AppRouterEnum.preventions.name,
      extra: {
        AppRouterKeys.bird: null,
      },
    );
  }

  Future<dynamic> healthDashboardToDiseaseUpsert({
    required List<DiseaseType> diseaseTypes,
    required Disease? disease,
  }) {
    return pushNamed(
      AppRouterEnum.diseaseUpsert.name,
      extra: {
        AppRouterKeys.diseaseTypes: diseaseTypes,
        AppRouterKeys.disease: disease,
      },
    );
  }

  Future<dynamic> healthDashboardToDiseases() async {
    return pushNamed(
      AppRouterEnum.diseases.name,
      extra: {
        AppRouterKeys.bird: null,
      },
    );
  }

  Future<dynamic> healthDashboardToDosageTasks() async {
    return pushNamed(
      AppRouterEnum.dosageTasks.name,
    );
  }
}
