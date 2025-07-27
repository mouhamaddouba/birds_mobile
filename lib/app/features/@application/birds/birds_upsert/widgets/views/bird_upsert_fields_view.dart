import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_list_upsert_images_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_up_form_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_button_view.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/widgets/views/bird_upsert_sex_type_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_divider_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_colors.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertFieldsView extends HookConsumerWidget {
  const BirdUpsertFieldsView({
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
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final bird = ref
        .read(
          birdUpsertControllerProvider,
        )
        .bird;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          BirdListUpsertImagesView(),

          // form up
          BirdUpFormView(),

          // Divider
          AppDividerWidget(
            color: AppColors.black06,
          ),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Sex
          BirdUpsertSexTypeView(),

          // Space
          Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Notes
          AppLabelValueWidget(
            label: context.localization.notes,
            valueWidget: AppTextFieldWidget(
              text: '',
              fontSize: AppDimensions.fontSize16,
              hintText: context.localization.typeHere,
              maxLines: 10,
              minLines: 6,
              textInputAction: TextInputAction.next,
            ),
          ),

          // Button
          BirdUpsertButtonView(),
        ],
      ),
    );
  }
}
