import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension ArticlesRouting on BuildContext {
  void articlesToArticleDetails({
    required String id,
  }) {
    // pushNamed(
    //   AppRouterEnum.articleDetails.name,
    //   extra: {
    //     AppRouterKeys.id: id,
    //   },
    // );
  }
}
