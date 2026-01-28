import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../birds/birds/models/bird.dart';
import '../../../../../birds/birds_sheet/widgets/choose_birds_widget.dart';
import '../../providers/diseases_upsert_controller_provider.dart';

class DiseaseUpsertChooseBirdsView extends ConsumerWidget {
  const DiseaseUpsertChooseBirdsView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    var disease = ref
        .read(
          diseaseUpsertControllerProvider,
        )
        .disease;

    return AppLabelValueWidget(
      label: context.localization.theBirds,
      isRequired: true,
      valueWidget: ChooseBirdsWidget(
        isSingleSelectionMode: false,
        birds: disease.bird == null
            ? null
            : [
                disease.bird ?? Bird.defaultObj(),
              ],
        isEnabled: isEditingMode,
        onChanged: (
          List<Bird>? values,
        ) {
          disease = ref
              .read(
                diseaseUpsertControllerProvider,
              )
              .disease;

          final controller = ref.read(
            diseaseUpsertControllerProvider.notifier,
          );
          controller.updateDisease(
            value: disease.copyWith(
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
