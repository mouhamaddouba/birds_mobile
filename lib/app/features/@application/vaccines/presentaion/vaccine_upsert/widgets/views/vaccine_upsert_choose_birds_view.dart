import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../birds/birds/models/bird.dart';
import '../../../../../birds/birds_sheet/widgets/choose_birds_widget.dart';
import '../../providers/vaccine_upsert_controller_provider.dart';

class VaccineUpsertChooseBirdsView extends ConsumerWidget {
  const VaccineUpsertChooseBirdsView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      vaccineUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final birds = ref
        .watch(
          vaccineUpsertControllerProvider,
        )
        .birds;

    var vaccine = ref
        .read(
          vaccineUpsertControllerProvider,
        )
        .vaccine;

    return AppLabelValueWidget(
      label: context.localization.theBirds,
      isRequired: true,
      valueWidget: ChooseBirdsWidget(
        isSingleSelectionMode: false,
        birds: birds.isNotEmpty
            ? birds
            : vaccine.bird == null
                ? null
                : [
                    vaccine.bird ?? Bird.defaultObj(),
                  ],
        isEnabled: isEditingMode,
        onChanged: (
          List<Bird>? values,
        ) {
          vaccine = ref
              .read(
                vaccineUpsertControllerProvider,
              )
              .vaccine;

          final controller = ref.read(
            vaccineUpsertControllerProvider.notifier,
          );
          controller.updateVaccine(
            value: vaccine.copyWith(
              bird: values?.firstOrNull,
              birdId: values?.firstOrNull?.id,
              clearBird: values == null,
            ),
          );
          controller.updateBirdIds(
            value: values ?? [],
          );
        },
      ),
    );
  }
}
