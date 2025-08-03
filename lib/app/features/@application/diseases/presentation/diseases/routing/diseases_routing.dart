import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';
import '../../../models/disease.dart';

extension DiseasesRouting on BuildContext {
  Future<dynamic> diseasesToDiseaseUpsert({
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
}
