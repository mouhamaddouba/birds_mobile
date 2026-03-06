import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_button_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';

import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertButtonView extends HookConsumerWidget {
  const BirdUpsertButtonView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final isSaving = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.isSaving,
      ),
    );

    if (!isEditingMode) {
      return SizedBox(
        height: AppDimensions.marginOrPadding20,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Space
        Gap(
          AppDimensions.marginOrPadding36,
        ),

        // Submit
        AppButtonWidget(
          text: context.localization.save,
          isLoading: isSaving,
          isGradient: false,
          color: isEditingMode ? context.theme.colorScheme.primary : context.theme.disabledColor,
          onPressed: () {
            final controller = ref.read(
              birdUpsertControllerProvider.notifier,
            );
            controller.upsert(
              onSuccess: (
                String message,
              ) async {
                await context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: DialogTypeEnum.success,
                );
              },
              onFailure: (
                String message,
                DialogTypeEnum dialogTypeEnum,
              ) async {
                await context.showAlertDialog(
                  message: message,
                  dialogTypeEnum: dialogTypeEnum,
                );
              },
            );
          },
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding32,
        ),
      ],
    );
  }
}
