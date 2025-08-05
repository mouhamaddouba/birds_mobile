import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/features/@application/birds/birds_upsert/providers/bird_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/widgets/color_drop_down_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';

import '../../../../../../core/values/app_dimensions.dart';

class BirdUpsertColorView extends HookConsumerWidget {
  const BirdUpsertColorView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final color = ref.watch(
      birdUpsertControllerProvider.select(
        (value) => value.colors,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.chooseAColor,
      isRequired: true,
      valueWidget: ColorDropDownWidget(
        color: color,
        onChange: (
          ColorModel? color,
        ) {
          final state = ref.read(
            birdUpsertControllerProvider,
          );

          final newState = state.copyWith(
            colors: state.colors?.copyWith(
              id: color?.id,
              name: color?.name,
              isActive: color?.isActive,
            ),
          );

          final controller = ref.read(
            birdUpsertControllerProvider.notifier,
          );
          controller.updateState(
            newState: newState,
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
