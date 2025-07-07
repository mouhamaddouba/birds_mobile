import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:bird_matching_app/app/features/models/order.dart';
import 'package:bird_matching_app/app/features/models/order_item.dart';
import 'package:bird_matching_app/app/routing/app_router_keys.dart';
import 'package:bird_matching_app/app/routing/app_router_routes.dart';

import '../../../../../models/product.dart';

extension OrdersRouting on BuildContext {
  Future<dynamic> ordersToProductDetails({
    required int productId,
    required Product? product,
    required Order? order,
    required OrderItem? orderItem,
  }) =>
      pushNamed(
        AppRouterEnum.productDetails.name,
        extra: {
          AppRouterKeys.productId: productId,
          AppRouterKeys.product: product,
          AppRouterKeys.order: order,
          AppRouterKeys.orderItem: orderItem,
        },
      );
}
