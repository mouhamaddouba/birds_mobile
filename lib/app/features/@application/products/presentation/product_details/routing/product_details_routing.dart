import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

import '../../../../../models/order.dart';
import '../../../../../models/product.dart';

extension ProductDetailsRouting on BuildContext {
  Future<dynamic> productDetailsToProductUpsert({
    required Product? product,
    required Order? order,
  }) =>
      pushNamed(
        AppRouterEnum.productUpsert.name,
        extra: {
          AppRouterKeys.product: product,
          AppRouterKeys.order: order,
        },
      );
}
