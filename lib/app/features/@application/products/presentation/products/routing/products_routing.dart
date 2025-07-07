import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

extension ProductsRouting on BuildContext {
  Future<dynamic> productsToProductsDetails({
    required int? id,
    required int quantity,
  }) {
    return pushNamed(
      AppRouterEnum.productDetails.name,
      extra: {
        AppRouterKeys.productId: id,
        AppRouterKeys.quantity: quantity,
      },
    );
  }
}
