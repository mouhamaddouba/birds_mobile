import 'package:birds_mobile/app/routing/app_router_keys.dart';
import 'package:birds_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension ArticlesRouting on BuildContext {
  void articlesToArticleDetails({
    required int id,
  }) {
    pushNamed(
      AppRouterEnum.articleDetails.name,
      extra: {
        AppRouterKeys.id: id,
      },
    );
  }
}
