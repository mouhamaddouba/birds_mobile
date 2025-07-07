import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/orders_list_view.dart';

class OrdersContent extends ConsumerWidget {
  const OrdersContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return OrdersListView();
  }
}
