// ignore_for_file: unused_import

import 'dart:io';

import 'package:birds_mobile/app/features/@application/birds/birds_upsert/providers/bird_upsert_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/global_widgets/app_container_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../bird_image_widget.dart';

class BirdUpsertImagesView extends HookConsumerWidget {
  const BirdUpsertImagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isFoster = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isFoster,
      ),
    );

    if (isFoster) {
      return const SizedBox.shrink();
    }

    final isLoading = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const SizedBox.shrink();
    }

    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final bird = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );

    final imagesToUpload = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.imagesToUpload,
      ),
    );

    final primaryImageIndex = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.primaryImageIndex,
      ),
    );

    // final images = [
    //   ...bird.images.map(
    //     (element) => element.imagePath,
    //   ),
    //   ...imagesToUpload.map(
    //     (element) => element.path,
    //   ),
    // ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Images title
        if (isEditingMode)
          AppTextWidget(
            context.localization.addBirdImages,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize18,
            fontWeight: FontWeight.w800,
          ),

        // Space
        if (isEditingMode)
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Images title
        if (isEditingMode)
          AppTextWidget(
            context.localization.maximumImagesAllowed,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize14,
            fontWeight: FontWeight.w500,
          ),

        if (!isEditingMode)
          AppTextWidget(
            context.localization.images,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize16,
            fontWeight: FontWeight.w600,
          ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding08,
        ),

        // Images
        AppContainerWidget(
          height: AppDimensions.height100,
          padding: EdgeInsets.zero,
          color: Colors.transparent,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: bird.images.length + imagesToUpload.length + (isEditingMode ? 1 : 0),
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
              if (index == 0 && isEditingMode) {
                return BirdImageWidget(
                  image: AppAssets.galleryAdd,
                  onTap: !isEditingMode
                      ? null
                      : () async {
                          final picker = ImagePicker();
                          final file = await picker.pickImage(
                            source: ImageSource.gallery,
                          );

                          if (file != null) {
                            final controller = ref.read(
                              birdUpsertControllerProvider.notifier,
                            );

                            controller.updateImages(
                              value: File(file.path),
                            );
                          }
                        },
                  backgroundColor: AppColors.white01,
                );
              }

              final calculatedIndex = isEditingMode ? index - 1 : index;

              final isUrl = calculatedIndex < bird.images.length;
              final path = isUrl ? bird.images[calculatedIndex].imagePath.toUrl : imagesToUpload[calculatedIndex - bird.images.length].path;
              final isPrimary = (primaryImageIndex ?? 0) == calculatedIndex;

              return BirdImageWidget(
                image: path,
                isPrimary: isPrimary,
                isSelected: isPrimary,
                onTap: !isEditingMode
                    ? null
                    : () {
                        ref
                            .read(
                              birdUpsertControllerProvider.notifier,
                            )
                            .updatePrimaryImage(
                              index: calculatedIndex,
                            );
                      },
                onClearTap: !isEditingMode
                    ? null
                    : () {
                        final controller = ref.read(
                          birdUpsertControllerProvider.notifier,
                        );

                        if (isUrl) {
                          final existingImage = bird.images[calculatedIndex];

                          controller.deleteExistingImage(
                            id: existingImage.id,
                          );
                        } else {
                          final uploadIndex = calculatedIndex - bird.images.length;

                          if (uploadIndex >= 0 && uploadIndex < imagesToUpload.length) {
                            controller.deleteNewImage(
                              index: uploadIndex,
                            );
                          }
                        }
                      },
                backgroundColor: AppColors.white01,
              );
            },
            separatorBuilder: (
              BuildContext context,
              int index,
            ) {
              // Space
              return const Gap(
                AppDimensions.marginOrPadding10,
              );
            },
          ),
        ),
      ],
    );
  }
}
