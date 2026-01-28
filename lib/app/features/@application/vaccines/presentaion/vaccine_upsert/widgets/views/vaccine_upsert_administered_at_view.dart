import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/providers/vaccine_upsert_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../global_widgets/app_date_time_pick_widget.dart';
import '../../../../../../../global_widgets/app_label_value_widget.dart';

class VaccineUpsertAdministeredAtView extends ConsumerWidget {
  const VaccineUpsertAdministeredAtView({super.key});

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

    var vaccine = ref
        .read(
          vaccineUpsertControllerProvider,
        )
        .vaccine;

    return AppLabelValueWidget(
      label: context.localization.startDate,
      isRequired: true,
      valueWidget: AppDateTimePickWidget(
        isEnabled: isEditingMode,
        dateTime: vaccine.administeredAt,
        withDate: true,
        withTime: false,
        onChange: (
          DateTime? dateTime,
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
              administeredAt: dateTime,
              clearadministeredAt: dateTime == null,
            ),
          );
        },
      ),
    );
  }
}
