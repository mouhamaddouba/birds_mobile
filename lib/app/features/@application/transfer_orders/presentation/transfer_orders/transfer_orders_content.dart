import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/transfer_orders_filter_view.dart';
import 'widgets/views/transfer_orders_list_view.dart';
import 'widgets/views/new/transfer_orders_new_view.dart';

class TransferOrdersContent extends ConsumerWidget {
  const TransferOrdersContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        // Filter
        TransferOrdersFilterView(),

        // New
        TransferOrdersNewView(),

        // List
        TransferOrdersListView(),
      ],
    );
  }
}
