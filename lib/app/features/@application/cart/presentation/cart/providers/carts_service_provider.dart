import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../application/carts_service.dart';

final cartsServiceProvider = Provider.autoDispose<CartsService>(
  (ref) {
    return CartsService(
      ref: ref,
    );
  },
);
