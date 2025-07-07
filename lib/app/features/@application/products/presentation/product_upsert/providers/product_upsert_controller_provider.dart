import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../product_upsert_controller.dart';
import '../ui/product_upsert_ui_state.dart';

final productUpsertControllerProvider = NotifierProvider.autoDispose<ProductUpsertController, ProductUpsertUiState>(
  () {
    return ProductUpsertController();
  },
);
