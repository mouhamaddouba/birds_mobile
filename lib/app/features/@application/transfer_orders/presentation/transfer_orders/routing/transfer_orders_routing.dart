import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../routing/app_router_keys.dart';
import '../../../../../../routing/app_router_routes.dart';
import '../../../../../models/order.dart';
import '../../../../../models/product.dart';
import '../../../../../models/transfer_order..dart';

extension TransferOrdersRouting on BuildContext {
  Future<dynamic> transferOrdersToProductUpsert({
    required Product? product,
    required Order? order,
    required TransferOrder? transferOrder,
  }) =>
      pushNamed(
        AppRouterEnum.productUpsert.name,
        extra: {
          AppRouterKeys.product: product,
          AppRouterKeys.order: order,
          AppRouterKeys.transferOrder: transferOrder,
        },
      );
}
