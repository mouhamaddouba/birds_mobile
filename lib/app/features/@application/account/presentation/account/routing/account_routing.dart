import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

extension AccountRouting on BuildContext {
  Future<dynamic> accountToAccountUpdate() async {
    return pushNamed(
      AppRouterEnum.accountUpdate.name,
    );
  }

  Future<dynamic> accountToPasswordUpdate() async {
    return pushNamed(
      AppRouterEnum.passwordUpdate.name,
    );
  }

  Future<dynamic> accountToAppAbout() async {
    return pushNamed(
      AppRouterEnum.appAbout.name,
    );
  }

  Future<dynamic> accountToAppPrivacy() async {
    return pushNamed(
      AppRouterEnum.appPrivacy.name,
    );
  }

  Future<dynamic> accountToAppContact() async {
    return pushNamed(
      AppRouterEnum.appContact.name,
    );
  }
}
