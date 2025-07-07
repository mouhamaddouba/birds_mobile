import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';

import '../../../../../../../core/values/app_dimensions.dart';
import '../../../../../../../global_widgets/app_default_dialog_widget.dart';
import '../../../../../products/presentation/products/view_models/product_view_model.dart';
import '../../../../../products/presentation/products/widgets/product_widget.dart';
import '../../providers/cart_controller_provider.dart';

class CartGridView extends ConsumerWidget {
  final List<ProductViewModel> productsViewModels;

  const CartGridView({
    super.key,
    required this.productsViewModels,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    if (productsViewModels.isEmpty) {
      return const Center(
        child: SizedBox.shrink(),
      );
    }

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final screenHeight = MediaQuery.of(
          context,
        ).size.height;
        final screenWidth = constraints.maxWidth;

        final minItemWidth = 150.0;
        final minItemHeight = 250.0;

        final crossAxisCount = (constraints.maxWidth / minItemWidth).floor().clamp(
              1,
              3,
            );
        final horizontalPadding = AppDimensions.marginOrPadding16 * (crossAxisCount + 1);
        final itemWidth = (screenWidth - horizontalPadding) / crossAxisCount;
        final itemHeight = minItemHeight;
        // final itemHeight = max(
        //   minItemHeight,
        //   screenHeight * 0.5,
        // );
        final childAspectRatio = itemWidth / itemHeight;

        return GridView.builder(
          padding: EdgeInsetsDirectional.only(
            top: AppDimensions.marginOrPadding16,
            bottom: AppDimensions.zero,
          ),
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
            mainAxisSpacing: AppDimensions.marginOrPadding16,
            crossAxisSpacing: AppDimensions.marginOrPadding16,
          ),
          itemCount: productsViewModels.length,
          itemBuilder: (
            BuildContext context,
            int index,
          ) {
            return ProductWidget(
              index: index,
              viewModel: productsViewModels[index],
              isInCart: true,
              onChange: (
                int quantity,
              ) {
                final controller = ref.read(
                  cartControllerProvider.notifier,
                );
                controller.updateQuantity(
                  value: quantity,
                  index: index,
                );
              },
              onDelete: () {
                final controller = ref.read(
                  cartControllerProvider.notifier,
                );
                controller.getAll(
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
            );
          },
        );
      },
    );
  }
}
