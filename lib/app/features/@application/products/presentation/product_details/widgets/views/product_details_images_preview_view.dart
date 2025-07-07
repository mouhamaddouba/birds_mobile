import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/models/product.dart';
import 'package:bird_matching_app/app/global_widgets/app_icon_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_image_widget.dart';

import '../../providers/product_details_controller_provider.dart';

class ProductDetailsImagesPreviewView extends ConsumerWidget {
  final Product product;

  const ProductDetailsImagesPreviewView({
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

    if (images.isEmpty) {
      return const SizedBox.shrink();
    }

    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Card(
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusDirectional.only(
            topStart: Radius.circular(
              AppDimensions.radius20,
            ),
            bottomStart: Radius.circular(
              AppDimensions.radius20,
            ),
          ),
        ),
        elevation: AppDimensions.elevation08,
        child: Container(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: AppDimensions.marginOrPadding16,
            vertical: AppDimensions.marginOrPadding16,
          ),
          width: context.width * 0.8,
          height: 200,
          decoration: BoxDecoration(
            color: context.theme.scaffoldBackgroundColor,
          ),
          child: Row(
            children: [
              // Backward
              AppIconWidget(
                iconData: Icons.arrow_back_ios,
                color: AppColors.gray05,
                onTap: () {
                  final controller = ref.read(
                    productDetailsControllerProvider.notifier,
                  );
                  controller.updateSelectedImageIndex(
                    value: -1,
                  );
                },
              ),

              // Image
              Expanded(
                child: AppImageWidget(
                  path: images[selectedImageIndex].toUrl,
                  fit: BoxFit.contain,
                ),
              ),

              // Forward
              AppIconWidget(
                iconData: Icons.arrow_forward_ios,
                color: AppColors.gray05,
                onTap: () {
                  final controller = ref.read(
                    productDetailsControllerProvider.notifier,
                  );
                  controller.updateSelectedImageIndex(
                    value: 1,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
