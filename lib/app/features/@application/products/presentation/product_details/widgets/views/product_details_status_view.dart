import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/product_details/routing/product_details_routing.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../../../../../models/order.dart';
import '../../../../../../models/order_item.dart';
import '../../providers/product_details_controller_provider.dart';

class ProductDetailsStatusView extends ConsumerWidget {
  const ProductDetailsStatusView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    var isEmployee = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.isEmployee,
      ),
    );

    if (!isEmployee) {
      return const SizedBox.shrink();
    }

    var order = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.order,
      ),
    );

    if (order == null) {
      return const SizedBox.shrink();
    }

    final orderItem = ref.read(
      productDetailsControllerProvider.select(
        (value) => value.orderItem,
      ),
    );

    var product = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.product,
      ),
    );

    return AppLabelValueWidget(
      label: 'حالة الطلب'.hardcoded,
      valueWidget: Row(
        children: [
          // Done
          Expanded(
            child: AppButtonWidget(
              text: 'تجهيز الطلب'.hardcoded,
              height: AppDimensions.height36,
              isGradient: false,
              onPressed: () {
                _makeAnAction(
                  context: context,
                  ref: ref,
                  order: order!,
                  orderItem: orderItem!,
                  isPrepare: true,
                  onSuccess: () async {
                    context.pop();
                    context.pop();
                  },
                );
              },
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Rejected
          Expanded(
            child: AppButtonWidget(
              text: 'مخالف للمواصفات'.hardcoded,
              height: AppDimensions.height36,
              color: AppColors.red05,
              isGradient: false,
              onPressed: () {
                _makeAnAction(
                  context: context,
                  ref: ref,
                  order: order!,
                  orderItem: orderItem!,
                  isPrepare: false,
                  onSuccess: () async {
                    context.pop();

                    order = ref
                        .read(
                          productDetailsControllerProvider,
                        )
                        .order;

                    product = ref
                        .read(
                          productDetailsControllerProvider,
                        )
                        .product;

                    await context.productDetailsToProductUpsert(
                      product: product,
                      order: order,
                    );

                    context.pop();
                  },
                );
              },
            ),
          ),
        ],
      ),
    ).addMargin(
      start: AppDimensions.pageHorizontalPadding,
      top: AppDimensions.marginOrPadding30,
      end: AppDimensions.pageHorizontalPadding,
    );
  }

  void _makeAnAction({
    required BuildContext context,
    required WidgetRef ref,
    required Order order,
    required OrderItem orderItem,
    required bool isPrepare,
    required Future<void> Function() onSuccess,
  }) {
    final controller = ref.read(
      productDetailsControllerProvider.notifier,
    );
    controller.makeAnAction(
      orderItemId: orderItem.id,
      isPrepare: isPrepare,
      onSuccess: (
        String message,
      ) async {
        await context.showAlertDialog(
          message: message,
          dialogTypeEnum: DialogTypeEnum.success,
          onOk: () {
            onSuccess();
          },
        );
      },
      onFailure: (
        String message,
        DialogTypeEnum dialogTypeEnum,
      ) async {
        await context.showAlertDialog(
          message: message,
          dialogTypeEnum: dialogTypeEnum,
        );
      },
    );
  }
}
