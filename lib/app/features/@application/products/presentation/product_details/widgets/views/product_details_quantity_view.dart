import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_button_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_divider_widget.dart';

import '../../../../../../../core/values/app_colors.dart';
import '../../../../../../../global_widgets/app_default_dialog_widget.dart';
import '../../../../../../../global_widgets/app_quantity_widget.dart';
import '../../../../../cart/presentation/cart/providers/carts_service_provider.dart';
import '../../providers/product_details_controller_provider.dart';

class ProductDetailsQuantityView extends HookConsumerWidget {
  const ProductDetailsQuantityView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final product = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.product,
      ),
    );

    final quantity = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.quantity,
      ),
    );

    final isEmployee = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.isEmployee,
      ),
    );

    if (isEmployee) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        // Divider
        AppDividerWidget(
          topValue: AppDimensions.marginOrPadding20,
          bottomValue: AppDimensions.zero,
        ).addMargin(
          start: AppDimensions.pageHorizontalPadding,
          end: AppDimensions.pageHorizontalPadding,
        ),

        // Add to cart
        Row(
          children: [
            // Add to cart
            Expanded(
              flex: 2,
              child: AppButtonWidget(
                text: 'أضف إلى عربة النقل'.hardcoded,
                textColor: AppColors.white01,
                width: double.infinity,
                height: AppDimensions.height40,
                color: AppColors.black05,
                onPressed: () {
                  final cartsService = ref.read(
                    cartsServiceProvider,
                  );
                  cartsService.upsert(
                    cartItemId: null,
                    productId: product.id,
                    quantity: quantity,
                    onSuccess: (
                      String message,
                    ) {
                      context.showAlertDialog(
                        message: message,
                        dialogTypeEnum: DialogTypeEnum.success,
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
                },
                isGradient: false,
              ),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding20,
            ),

            // Quantity
            Expanded(
              flex: 1,
              child: AppQuantityWidget(
                quantity: quantity,
                availableQuantity: int.parse(
                  product.count,
                ),
                onChange: (
                  int quantity,
                ) {
                  final state = ref.read(
                    productDetailsControllerProvider,
                  );
                  final newState = state.copyWith(
                    quantity: state.quantity+ quantity,
                  );

                  final controller = ref.read(
                    productDetailsControllerProvider.notifier,
                  );
                  controller.updateState(
                    newState: newState,
                  );
                },
              ),
            ),
          ],
        ).addMargin(
          start: AppDimensions.pageHorizontalPadding,
          top: AppDimensions.marginOrPadding30,
          end: AppDimensions.pageHorizontalPadding,
        ),
      ],
    );
  }
}
