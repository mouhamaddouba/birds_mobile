import 'dart:io';

import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/providers/bird_upsert_controller_provider.dart';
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
import 'package:bird_matching_app/app/global_widgets/app_text_widget.dart';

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
      return SizedBox.shrink();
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

        //
        if (isEditingMode)
          Gap(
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
        Gap(
          AppDimensions.marginOrPadding08,
        ),

        // Images
        SizedBox(
          height: AppDimensions.width80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: bird.images.length + imagesToUpload.length + 1,
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
              if (index == 0) {
                return BirdImageWidget(
                  image: AppAssets.galleryAdd,
                  onTap: () async {
                    final picker = ImagePicker();
                    final file = await picker.pickImage(
                      source: ImageSource.gallery,
                    );

                    if (file != null) {
                      final controller = ref.read(
                        birdUpsertControllerProvider.notifier,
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

              final isUrl = index <= bird.images.length;
              final path = isUrl ? bird.images[index - 1].imagePath.toUrl : imagesToUpload[index - bird.images.length - 1].path;

              return BirdImageWidget(
                image: path,
                onClearTap: isUrl
                    ? null
                    : () {
                        final controller = ref.read(
                          birdUpsertControllerProvider.notifier,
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
