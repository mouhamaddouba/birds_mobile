import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/features/@application/birds/markings_sheet/widgets/choose_markings_widget.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/widgets/marking_drop_down_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import '../../../../../../core/values/app_dimensions.dart';
import '../../../birds/models/bird.dart';
import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertMarkingView extends HookConsumerWidget {
  const BirdUpsertMarkingView({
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
      label: context.localization.theTrademark,
      isRequired: true,
      valueWidget: ChooseMarkingsWidget(
        isEnabled: isEditingMode,
        markings: bird.markings,
        onChanged: (
          markings,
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
              markings: markings,
            ),
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
