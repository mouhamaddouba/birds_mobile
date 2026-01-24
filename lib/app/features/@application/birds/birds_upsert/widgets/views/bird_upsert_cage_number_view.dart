import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_colors.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';

import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertCageNumberView extends HookConsumerWidget {
  const BirdUpsertCageNumberView({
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

    if (!isFoster) {
      return SizedBox.shrink();
    }

    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final bird = ref.read(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );

    // Cage number label and widget
    return AppLabelValueWidget(
      label: context.localization.cageNumber,
      valueWidget: AppTextFieldWidget(
        text: bird.cageNumber?.toString() ?? '',
        isEnabled: isEditingMode,
        keyboardType: TextInputType.number,
        fontSize: AppDimensions.fontSize16,
        hintText: context.localization.typeHere,
        maxLines: 1,
        minLines: 1,
        textInputAction: TextInputAction.next,
        onChanged: (
          value,
        ) {
          final currentBird = ref
              .read(
                birdUpsertControllerProvider,
              )
              .bird;

          final controller = ref.read(
            birdUpsertControllerProvider.notifier,
          );

          controller.updateBird(
            value: currentBird.copyWith(
              cageNumber: value.isEmpty
                  ? null
                  : int.parse(
                      value,
                    ),
            ),
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
