import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_back_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsAppBarView extends ConsumerWidget {
  const ProductDetailsAppBarView({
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

    return Column(
      children: [
        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Title
        Row(
          children: [
            // Back
            AppBackWidget(
              onTap: () async {
                context.pop();
              },
            ),

            // Title
            Expanded(
              child: Center(
                child: AppTextWidget(
                  product.name,
                  textAlign: TextAlign.start,
                  textColor: context.theme.colorScheme.onPrimary,
                  fontSize: AppDimensions.fontSize18,
                  fontWeight: FontWeight.w800,
                  maxLines: 1,
                ),
              ),
            ),

            // Space
            SizedBox(
              width: AppDimensions.width40,
              height: AppDimensions.height40,
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.zero,
        ),
      ],
    );
  }
}
