import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/providers/breeding_upsert_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_sheet/widgets/choose_birds_widget.dart';
import 'package:collection/collection.dart';

class BreedingUpsertCockBirdView extends ConsumerWidget {
  const BreedingUpsertCockBirdView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final cockBirds = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.cockBirds,
      ),
    );
    final cockBirdId = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding.cockBirdId,
      ),
    );
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );
    final localization = context.localization;

    final selectedBird = cockBirds.firstWhereOrNull(
          (e) => e.id == cockBirdId,
        ) ??
        ref.read(breedingUpsertControllerProvider).breeding.cockBird;

    return AppLabelValueWidget(
      label: localization.cockBird,
      valueWidget: ChooseBirdsWidget(
        isEnabled: true,
        isSingleSelectionMode: true,
        title: localization.cockBird,
        sex: 'cock',
        birds: selectedBird != null
            ? [
                selectedBird,
              ]
            : [],
        onChanged: (birds) {
          if (birds != null && birds.isNotEmpty) {
            final current = ref.read(breedingUpsertControllerProvider).breeding;
            controller.updateBreeding(
              current.copyWith(
                cockBirdId: birds.first.id,
              ),
            );
          }
        },
      ),
    );
  }
}
