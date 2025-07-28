import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertSexTypeView extends HookConsumerWidget {
  const BirdUpsertSexTypeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final bird = ref
        .read(
          birdUpsertControllerProvider,
        )
        .bird;

    final isLoading = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Parentage (Optional)
          AppLabelValueWidget(
            label: context.localization.lineageOptional,
            isRequired: false,
            labelTextColor: AppColors.black06,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),

          Row(
            children: [
              // Name
              Expanded(
                child: AppLabelValueWidget(
                  label: context.localization.hexRingNumber,
                  isRequired: true,
                  valueWidget: AppTextFieldWidget(
                    text: '',
                    fontSize: AppDimensions.fontSize16,
                    hintText: context.localization.typeHere,
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ),
              // Space

              Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Code
              Expanded(
                child: AppLabelValueWidget(
                  label: context.localization.hexRingNumber,
                  isRequired: true,
                  valueWidget: AppTextFieldWidget(
                    text: '',
                    fontSize: AppDimensions.fontSize16,
                    hintText: context.localization.typeHere,
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ),
            ],
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding16,
          ),

          Row(
            children: [
              // Name
              Expanded(
                child: AppLabelValueWidget(
                  label: context.localization.cockRingNumber,
                  isRequired: true,
                  valueWidget: AppTextFieldWidget(
                    text: '',
                    fontSize: AppDimensions.fontSize16,
                    hintText: context.localization.typeHere,
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ),

              // Space
              Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Code
              Expanded(
                child: AppLabelValueWidget(
                  label: context.localization.hexRingNumber,
                  isRequired: true,
                  valueWidget: AppTextFieldWidget(
                    text: '',
                    fontSize: AppDimensions.fontSize16,
                    hintText: context.localization.typeHere,
                    textInputAction: TextInputAction.next,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
