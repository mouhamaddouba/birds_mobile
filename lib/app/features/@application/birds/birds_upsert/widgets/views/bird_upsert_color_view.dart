import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/providers/bird_upsert_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';

import '../../../../../../core/values/app_dimensions.dart';
import '../../../../dashboard/presentation/dashboard/models/color/color_model.dart';
import '../../../colors_sheet/widgets/choose_colors_widget.dart';

class BirdUpsertColorView extends HookConsumerWidget {
  const BirdUpsertColorView({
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

    final bird = ref.read(
      birdUpsertControllerProvider.select(
        (value) => value.bird,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.chooseAColor,
      isRequired: true,
      valueWidget: ChooseColorsWidget(
        isSingleSelectionMode: true,
        isEnabled: isEditingMode,
        colors: bird.color == null
            ? null
            : [
                bird.color ?? ColorModel.defaultObj(),
              ],
        onChanged: (
          colors,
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
              colorId: colors?.firstOrNull?.id,
            ),
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
