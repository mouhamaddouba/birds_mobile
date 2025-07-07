import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../orders_controller.dart';
import '../ui/orders_ui_state.dart';

final ordersControllerProvider = NotifierProvider.autoDispose<OrdersController, OrdersUiState>(
  () {
    return OrdersController();
  },
);
