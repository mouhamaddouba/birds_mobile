import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/models/product.dart';

import '../../../product_upsert/widgets/product_image_widget.dart';
import '../../providers/product_details_controller_provider.dart';

class ProductDetailsImagesView extends ConsumerWidget {
  final Product product;

  const ProductDetailsImagesView({
    super.key,
    required this.product,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedImageIndex = ref.watch(
      productDetailsControllerProvider.select(
        (value) => value.selectedImageIndex,
      ),
    );

    final images = product.getImages();

    return SizedBox(
      height: AppDimensions.width80,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        padding: EdgeInsetsDirectional.only(
          start: AppDimensions.pageHorizontalPadding,
          end: AppDimensions.pageHorizontalPadding,
        ),
        itemCount: images.length,
        itemBuilder: (
          BuildContext context,
          int index,
        ) {
          return ProductImageWidget(
            image: images[index].toUrl,
            backgroundColor: AppColors.gray08,
            isSelected: index == selectedImageIndex,
            onTap: () {
              final state = ref.read(
                productDetailsControllerProvider,
              );

              final controller = ref.read(
                productDetailsControllerProvider.notifier,
              );
              controller.updateState(
                newState: state.copyWith(
                  selectedImageIndex: index,
                ),
              );
            },
          );
        },
        separatorBuilder: (
          BuildContext context,
          int index,
        ) {
          return Gap(
            AppDimensions.marginOrPadding10,
          );
        },
      ),
    );
  }
}
