import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../birds/birds_sheet/widgets/choose_birds_widget.dart';
import '../../providers/vaccine_upsert_controller_provider.dart';

class VaccineUpsertChooseBirdsView extends ConsumerWidget {
  const VaccineUpsertChooseBirdsView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppLabelValueWidget(
      label: context.localization.theBirds,
      valueWidget: ChooseBirdsWidget(
        isEnabled: true,
        onChanged: (bird) {
          final vaccine = ref
              .read(
                vaccineUpsertControllerProvider,
              )
              .vaccine;

          final controller = ref.read(
            vaccineUpsertControllerProvider.notifier,
          );
          controller.updateVaccine(
            value: vaccine.copyWith(
              bird: bird,
            ),
          );
        },
      ),
    );
  }
}
