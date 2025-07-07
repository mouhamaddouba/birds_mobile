import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/product_details/providers/product_details_controller_provider.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';

import 'widgets/views/product_details_employee_view.dart';
import 'widgets/views/product_details_images_preview_view.dart';
import 'widgets/views/product_details_images_view.dart';
import 'widgets/views/product_details_info_view.dart';
import 'widgets/views/product_details_quantity_view.dart';
import 'widgets/views/product_details_status_view.dart';

class ProductDetailsContent extends ConsumerWidget {
  const ProductDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final product = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.product,
      ),
    );

    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Image preview
        ProductDetailsImagesPreviewView(
          product: product,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Images
        ProductDetailsImagesView(
          product: product,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Images
        ProductDetailsInfoView(
          product: product,
        ).addMargin(
          start: AppDimensions.pageHorizontalPadding,
          end: AppDimensions.pageHorizontalPadding,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding30,
        ),

        // Description
        AppLabelValueWidget(
          label: 'الوصف'.hardcoded,
          value: product.description,
          isVertical: true,
        ).addMargin(
          start: AppDimensions.pageHorizontalPadding,
          end: AppDimensions.pageHorizontalPadding,
        ),

        // Quantity
        ProductDetailsQuantityView(),

        // Employee
        ProductDetailsEmployeeView(),

        // Status
        ProductDetailsStatusView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding200,
        ),
      ],
    );
  }
}
