import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../cart_controller.dart';
import '../ui/cart_ui_state.dart';

final cartControllerProvider = NotifierProvider.autoDispose<CartController, CartUiState>(
  () {
    return CartController();
  },
);
