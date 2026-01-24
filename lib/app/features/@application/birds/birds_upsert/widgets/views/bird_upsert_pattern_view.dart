import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/features/@application/birds/patterns_sheet/widgets/choose_patterns_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import '../../../../../../core/values/app_dimensions.dart';
import '../../providers/bird_upsert_controller_provider.dart';

class BirdUpsertPatternView extends HookConsumerWidget {
  const BirdUpsertPatternView({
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

    // Only show for normal birds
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

    // Pattern selection section
    return AppLabelValueWidget(
      label: context.localization.patterns,
      isRequired: true,
      valueWidget: ChoosePatternsWidget(
        isEnabled: isEditingMode,
        patterns: bird.patterns,
        onChanged: (
          patterns,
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
              patterns: patterns ?? [],
            ),
          );
        },
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding20,
    );
  }
}
