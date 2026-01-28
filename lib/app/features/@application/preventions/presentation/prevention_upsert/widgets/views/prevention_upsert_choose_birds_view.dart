import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../birds/birds/models/bird.dart';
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
      isRequired: true,
      valueWidget: ChooseBirdsWidget(
        isSingleSelectionMode: false,
        isEnabled: isEditingMode,
        birds: prevention.bird == null
            ? null
            : [
                prevention.bird ?? Bird.defaultObj(),
              ],
        onChanged: (
          List<Bird>? values,
        ) {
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
              bird: values?.firstOrNull,
              birdId: values?.firstOrNull?.id,
              clearBird: values == null,
            ),
          );
          controller.updateBirdIds(
            value: values
                    ?.map(
                      (e) => e.id,
                    )
                    .toList() ??
                [],
          );
        },
      ),
    );
  }
}
