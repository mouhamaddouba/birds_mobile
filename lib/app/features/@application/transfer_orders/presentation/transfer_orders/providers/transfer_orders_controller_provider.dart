import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../transfer_orders_controller.dart';
import '../ui/transfer_orders_ui_state.dart';

final transferOrdersControllerProvider = NotifierProvider.autoDispose<TransferOrdersController, TransferOrdersUiState>(
      () {
    return TransferOrdersController();
  },
);
