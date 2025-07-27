import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/providers/bird_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_color_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_marking_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';

class BirdUpFormView extends HookConsumerWidget {
  const BirdUpFormView({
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

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Ring Number
          AppLabelValueWidget(
            label: context.localization.ringNumber,
            isRequired: true,
            valueWidget: AppTextFieldWidget(
              text: bird.ringNumber,
              fontSize: AppDimensions.fontSize16,
              hintText: context.localization.typeHere,
              textInputAction: TextInputAction.next,
            ),
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Color
          BirdUpsertColorView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Hatch year
          AppLabelValueWidget(
            label: context.localization.hatchYear,
            isRequired: true,
            valueWidget: AppTextFieldWidget(
              text: bird.hatchYear.toString(),
              keyboardType: TextInputType.number,
              fontSize: AppDimensions.fontSize16,
              hintText: context.localization.typeHere,
              textInputAction: TextInputAction.next,
            ),
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding20,
          ),

          // Sex
          // BirdUpsertColorView(
          //   label: context.localization.color,
          // ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Marking
          BirdUpsertMarkingView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Sex
          // BirdUpsertColorView(
          //   label: context.localization.status,
          // ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),
        ],
      ),
    );
  }
}
