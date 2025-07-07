import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/products/providers/products_controller_provider.dart'
    show productsControllerProvider;
import 'package:bird_matching_app/app/features/@application/products/presentation/products/widgets/views/products_type_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';

import 'widgets/views/products_grid_view.dart';
import 'widgets/views/products_repo_view.dart';

class ProductsContent extends ConsumerWidget {
  const ProductsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      productsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final isLoading = ref.watch(
      productsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding20,
        ),

        // Repo
        ProductsRepoView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Collection
        ProductsTypeView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Progress
        if (isLoading) AppProgressWidget(),

        // Products
        if (!isLoading && viewModels.isNotEmpty)
          ProductsGridView(
            productsViewModels: viewModels,
          ),
      ],
    );
  }
}
