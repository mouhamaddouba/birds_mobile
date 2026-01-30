import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../dashboard/presentation/dashboard/models/color/color_model.dart';
import '../../../colors_sheet/widgets/choose_colors_widget.dart';
import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertColorModifierView extends HookConsumerWidget {
  const BirdUpsertColorModifierView({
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

    // Color modifier is only for normal birds
    if (isFoster) {
      return const SizedBox.shrink();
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

    // Color modifier selection section
    return AppLabelValueWidget(
      label: context.localization.colorModifier,
      isRequired: false,
      valueWidget: ChooseColorsWidget(
        isSingleSelectionMode: true,
        isEnabled: isEditingMode,
        isColorModifier: true,
        colors: bird.colorModifier == null
            ? null
            : [
                bird.colorModifier ?? ColorModel.defaultObj(),
              ],
        onChanged: (
          colors,
        ) {
          final bird = ref
              .read(
                birdUpsertControllerProvider,
              )
              .bird;

          final controller = ref.read(
            birdUpsertControllerProvider.notifier,
          );

          controller.updateBird(
            value: bird.copyWith(
              colorModifierId: colors?.firstOrNull?.id,
              colorModifier: colors?.firstOrNull,
            ),
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
