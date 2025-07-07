import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/orders/presentation/orders/providers/orders_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/orders/presentation/orders/widgets/order_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';

class OrdersListView extends ConsumerWidget {
  const OrdersListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      ordersControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    final orders = ref.watch(
      ordersControllerProvider.select(
        (value) => value.orders,
      ),
    );

    return ListView.separated(
      padding: EdgeInsets.only(
        top: AppDimensions.marginOrPadding20,
        bottom: AppDimensions.marginOrPadding300,
      ),
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      physics: BouncingScrollPhysics(),
      itemCount: orders.length,
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        return OrderWidget(
          order: orders[index],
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
