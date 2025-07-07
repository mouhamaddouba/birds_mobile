import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'carts_service_provider.dart';

final cartItemsCountProvider = StateProvider<int>(
  (ref) {
    final cartService = ref.read(
      cartsServiceProvider,
    );

    return cartService.cartItemsCount ?? 0;
  },
);
