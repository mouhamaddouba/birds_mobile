import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/providers/diseases_upsert_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../global_widgets/app_date_time_pick_widget.dart';
import '../../../../../../../global_widgets/app_label_value_widget.dart';

class DiseaseUpsertEndDateView extends ConsumerWidget {
  const DiseaseUpsertEndDateView({
    super.key,
  });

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

    final disease = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.disease,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.endDate,
      valueWidget: AppDateTimePickWidget(
        isEnabled: isEditingMode,
        dateTime: disease.endDate,
        withDate: true,
        withTime: false,
        onChange: (
          DateTime? dateTime,
        ) {
          final controller = ref.read(
            diseaseUpsertControllerProvider.notifier,
          );
          controller.updateEndDate(
            value: dateTime,
          );
        },
      ),
    );
  }
}
