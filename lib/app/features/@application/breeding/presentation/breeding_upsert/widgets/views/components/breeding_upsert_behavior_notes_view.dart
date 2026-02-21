import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertBehaviorNotesView extends ConsumerWidget {
  const BreedingUpsertBehaviorNotesView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final behaviorNotes = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding.behaviorNotes,
      ),
    );
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );
    final localization = context.localization;

    return AppLabelValueWidget(
      label: localization.behaviorNotes,
      valueWidget: AppTextFieldWidget(
        text: behaviorNotes ?? '',
        onChanged: (val) {
          final current = ref
              .read(
                breedingUpsertControllerProvider,
              )
              .breeding;
          controller.updateBreeding(
            current.copyWith(
              behaviorNotes: val,
            ),
          );
        },
        minLines: 3,
        maxLines: 3,
        hintText: ' ',
      ),
    );
  }
}
