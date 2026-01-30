import 'dart:io';

import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/widgets/bird_image_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
// import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/core/values/constants/app_assets.dart';
import 'package:birds_mobile/app/global_widgets/app_text_widget.dart';

import '../../providers/bird_upsert_controller_provider.dart';
// import '../../../birds/models/bird.dart' as bird_model;

class BirdListUpsertImagesView extends HookConsumerWidget {
  const BirdListUpsertImagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const SizedBox.shrink();
    }

    final bird = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );

    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final imagesToUpload = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.imagesToUpload,
      ),
    );

    final imageWidgets = <Widget>[];

    if (isEditingMode) {
      imageWidgets.add(
        BirdImageWidget(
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
        ),
      );
    }

    for (final image in bird.images) {
      imageWidgets.add(
        BirdImageWidget(
          image: image.imagePath.toUrl,
          isPrimary: bird.primaryImage?.id == image.id,
          onSetPrimary: isEditingMode
              ? () {
                  final controller = ref.read(
                    birdUpsertControllerProvider.notifier,
                  );
                  controller.setPrimaryImage(
                    image: image,
                  );
                }
              : null,
          onClearTap: isEditingMode
              ? () {
                  final controller = ref.read(
                    birdUpsertControllerProvider.notifier,
                  );
                  controller.deleteExistingImage(
                    id: image.id,
                  );
                }
              : null,
          backgroundColor: AppColors.white01,
        ),
      );
    }

    for (final file in imagesToUpload) {
      imageWidgets.add(
        BirdImageWidget(
          image: file.path,
          onClearTap: isEditingMode
              ? () {
                  final controller = ref.read(
                    birdUpsertControllerProvider.notifier,
                  );
                  // We need to find the correct index in the original list
                  // or pass the specific file instance if modify deleteImage to take file
                  // But controller takes index.
                  // imagesToUpload is the source list.
                  final reversedIndex = imagesToUpload.indexOf(
                    file,
                  );
                  if (reversedIndex != -1) {
                    controller.deleteNewImage(
                      index: reversedIndex,
                    );
                  }
                }
              : null,
          backgroundColor: AppColors.white01,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppLabelWidget(
          label: context.localization.image,
          textColor: context.theme.textTheme.labelMedium!.color,
          fontSize: context.theme.textTheme.labelLarge!.fontSize,
          fontWeight: FontWeight.w700,
          isRequired: true,
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding08,
        ),

        // Images
        SizedBox(
          height: AppDimensions.height120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: imageWidgets.length,
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
              return imageWidgets[index];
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

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        AppTextWidget(
          context.localization.birdImagesUploadHelper,
          fontSize: 13,
        ),
      ],
    );
  }
}
