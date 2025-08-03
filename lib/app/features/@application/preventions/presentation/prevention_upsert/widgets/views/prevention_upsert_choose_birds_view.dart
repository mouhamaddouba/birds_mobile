import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../birds/birds_sheet/widgets/choose_birds_widget.dart';
import '../../providers/prevention_upsert_controller_provider.dart';

class PreventionUpsertChooseBirdsView extends ConsumerWidget {
  const PreventionUpsertChooseBirdsView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    var prevention = ref
        .read(
          preventionUpsertControllerProvider,
        )
        .prevention;

    return AppLabelValueWidget(
      label: context.localization.theBirds,
      valueWidget: ChooseBirdsWidget(
        isEnabled: isEditingMode,
        bird: prevention.bird,
        onChanged: (bird) {
          prevention = ref
              .read(
                preventionUpsertControllerProvider,
              )
              .prevention;

          final controller = ref.read(
            preventionUpsertControllerProvider.notifier,
          );
          controller.updatePrevention(
            value: prevention.copyWith(
              bird: bird,
              birdId: bird?.id,
              clearBird: bird == null,
            ),
          );
        },
      ),
    );
  }
}
