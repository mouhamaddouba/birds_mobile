import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/providers/breeding_upsert_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_sheet/widgets/choose_birds_widget.dart';
import 'package:collection/collection.dart';

class BreedingUpsertHenBirdView extends ConsumerWidget {
  const BreedingUpsertHenBirdView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final henBirds = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.henBirds,
      ),
    );
    final henBirdId = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding.henBirdId,
      ),
    );
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );
    final localization = context.localization;

    final selectedBird = henBirds.firstWhereOrNull(
          (e) => e.id == henBirdId,
        ) ??
        ref.read(breedingUpsertControllerProvider).breeding.henBird;

    return AppLabelValueWidget(
      label: localization.henBird,
      valueWidget: ChooseBirdsWidget(
        isEnabled: true,
        isSingleSelectionMode: true,
        title: localization.henBird,
        sex: 'hen',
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
                henBirdId: birds.first.id,
              ),
            );
          }
        },
      ),
    );
  }
}
