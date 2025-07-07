import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_back_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_divider_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../providers/product_upsert_controller_provider.dart';
import 'product_upsert_images_view.dart';

class ProductUpsertAppBarView extends ConsumerWidget {
  const ProductUpsertAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final order = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.order,
      ),
    );

    final transferOrder = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.transferOrder,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Title
        if (order == null && transferOrder == null)
          AppTextWidget(
            'إضافة منتج'.hardcoded,
            textAlign: TextAlign.start,
            textColor: context.theme.colorScheme.onPrimary,
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w800,
          ),

        // With order
        if (order != null || transferOrder != null)
          Row(
            children: [
              // Back
              AppBackWidget(),

              // Space
              const Gap(
                AppDimensions.marginOrPadding16,
              ),

              // Title Order
              if (order != null)
                AppTextWidget(
                  'مخالف للمواصفات'.hardcoded,
                  textAlign: TextAlign.start,
                  textColor: context.theme.colorScheme.onPrimary,
                  fontSize: AppDimensions.fontSize18,
                  fontWeight: FontWeight.w800,
                ),

              // Title Transfer Order
              if (transferOrder != null)
                AppTextWidget(
                  'استلام الطلب'.hardcoded,
                  textAlign: TextAlign.start,
                  textColor: context.theme.colorScheme.onPrimary,
                  fontSize: AppDimensions.fontSize18,
                  fontWeight: FontWeight.w800,
                ),
            ],
          ),

        // Divider
        AppDividerWidget(
          color: AppColors.black06,
        ),

        // Images
        ProductUpsertImagesView(),

        // Space
        const Gap(
          AppDimensions.zero,
        ),
      ],
    );
  }
}
