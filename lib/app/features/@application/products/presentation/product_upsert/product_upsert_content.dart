import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/product_upsert_fields_view.dart';

class ProductUpsertContent extends ConsumerWidget {
  const ProductUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return ProductUpsertFieldsView();
  }
}
