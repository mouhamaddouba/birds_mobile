import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:birds_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/bird.dart';

extension BirdsRouting on BuildContext {
  Future<dynamic> birdsToUpsertBird({
    required int? id,
    required bool? isFoster,
    int? year,
    Bird? sire,
    Bird? dam,
  }) async {
    return pushNamed(
      AppRouterEnum.upsertBird.name,
      extra: {
        AppRouterKeys.id: id,
        AppRouterKeys.isFoster: isFoster,
        AppRouterKeys.year: year,
        AppRouterKeys.sire: sire,
        AppRouterKeys.dam: dam,
      },
    );
  }

  Future<dynamic> birdsToVaccines({
    required Bird? bird,
  }) async {
    return pushNamed(
      AppRouterEnum.vaccines.name,
      extra: {
        AppRouterKeys.bird: bird,
      },
    );
  }

  Future<dynamic> birdsToPreventions({
    required Bird? bird,
  }) async {
    return pushNamed(
      AppRouterEnum.preventions.name,
      extra: {
        AppRouterKeys.bird: bird,
      },
    );
  }

  Future<dynamic> birdsToDiseases({
    required Bird? bird,
  }) async {
    return pushNamed(
      AppRouterEnum.diseases.name,
      extra: {
        AppRouterKeys.bird: bird,
      },
    );
  }

  Future<dynamic> birdsToFosterSchedule() async {
    return pushNamed(
      AppRouterEnum.fosterSchedule.name,
    );
  }
}
