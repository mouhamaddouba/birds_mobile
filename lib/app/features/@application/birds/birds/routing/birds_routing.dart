import 'package:bird_matching_app/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension BirdsRouting on BuildContext {
  void listBirdsToUpsertBird() {
    pushNamed(
      AppRouterEnum.upsertBird.name,
    );
  }
}
