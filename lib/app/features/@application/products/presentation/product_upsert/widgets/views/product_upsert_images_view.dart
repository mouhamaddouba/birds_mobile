import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/core/values/constants/app_assets.dart';
import 'package:bird_matching_app/app/core/values/constants/app_urls.dart';
import 'package:bird_matching_app/app/features/@application/products/presentation/product_upsert/widgets/product_image_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

import '../../providers/product_upsert_controller_provider.dart';

class ProductUpsertImagesView extends HookConsumerWidget {
  const ProductUpsertImagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const SizedBox.shrink();
    }

    final product = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.product,
      ),
    );

    final imagesToUpload = ref.watch(
      productUpsertControllerProvider.select(
        (value) => value.imagesToUpload,
      ),
    );

    // final images = [
    //   ...product.images.map(
    //     (element) => element.image,
    //   ),
    //   ...imagesToUpload.map(
    //     (element) => element.path,
    //   ),
    // ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Images title
        AppTextWidget(
          'إضافة صورة المنتج'.hardcoded,
          textAlign: TextAlign.start,
          textColor: context.theme.colorScheme.onPrimary,
          fontSize: AppDimensions.fontSize18,
          fontWeight: FontWeight.w800,
        ),

        // Images title
        AppTextWidget(
          'حد أقصى 5 صور'.hardcoded,
          textAlign: TextAlign.start,
          textColor: context.theme.colorScheme.onPrimary,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w500,
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding08,
        ),

        // Images
        SizedBox(
          height: AppDimensions.width80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: product.images.length + imagesToUpload.length + 1,
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
              if (index == 0) {
                return ProductImageWidget(
                  image: AppAssets.galleryAdd,
                  onTap: () async {
                    final picker = ImagePicker();
                    final file = await picker.pickImage(
                      source: ImageSource.gallery,
                    );

                    if (file != null) {
                      final controller = ref.read(
                        productUpsertControllerProvider.notifier,
                      );
                      controller.updateImages(
                        value: File(
                          file.path,
                        ),
                      );
                    }
                  },
                  backgroundColor: AppColors.white01,
                );
              }

              final isUrl = index <= product.images.length;
              final path = isUrl ? product.images[index - 1].image.toUrl : imagesToUpload[index - product.images.length - 1].path;

              return ProductImageWidget(
                image: path,
                onClearTap: isUrl
                    ? null
                    : () {
                        final controller = ref.read(
                          productUpsertControllerProvider.notifier,
                        );
                        controller.deleteImage(
                          index: index - 1,
                        );
                      },
                backgroundColor: AppColors.white01,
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
        ),
      ],
    );
  }
}
