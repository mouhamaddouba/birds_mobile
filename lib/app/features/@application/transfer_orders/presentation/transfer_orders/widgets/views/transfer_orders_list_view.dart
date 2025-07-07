import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';

import '../../providers/transfer_orders_controller_provider.dart';
import '../../ui/transfer_orders_ui_state.dart';
import '../transfer_order_widget.dart';

class TransferOrdersListView extends ConsumerWidget {
  const TransferOrdersListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final isLoading = ref.watch(
    //   transferOrdersControllerProvider.select(
    //     (value) => value.isLoading,
    //   ),
    // );
    //
    // if (isLoading) {
    //   return Center(
    //     child: AppProgressWidget(),
    //   ).addMargin(
    //     top: AppDimensions.marginOrPadding200,
    //   );
    // }

    final transferOrders = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.transferOrders,
      ),
    );

    final filterStatus = ref.watch(
      transferOrdersControllerProvider.select(
        (value) => value.filterStatus,
      ),
    );

    if (filterStatus == newStep01FilterStatus || filterStatus == newStep02FilterStatus) {
      return const SizedBox.shrink();
    }

    return ListView.separated(
      padding: EdgeInsets.only(
        top: AppDimensions.marginOrPadding20,
        bottom: AppDimensions.marginOrPadding300,
      ),
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      physics: BouncingScrollPhysics(),
      itemCount: transferOrders.length,
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        return TransferOrderWidget(
          transferOrder: transferOrders[index],
        );
      },
      separatorBuilder: (
        BuildContext context,
        int index,
      ) {
        return Gap(
          AppDimensions.marginOrPadding30,
        );
      },
    );
  }
}
