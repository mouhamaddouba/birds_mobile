import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../global_widgets/app_date_time_pick_widget.dart';
import '../../../../../../../global_widgets/app_label_value_widget.dart';
import '../../providers/diseases_upsert_controller_provider.dart';

class DiseasesUpsertDiagnosedAtView extends ConsumerWidget {
  const DiseasesUpsertDiagnosedAtView({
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

    var disease = ref
        .read(
          diseaseUpsertControllerProvider,
        )
        .disease;

    return AppLabelValueWidget(
      label: context.localization.diagnosedAt,
      isRequired: true,
      valueWidget: AppDateTimePickWidget(
        isEnabled: isEditingMode,
        dateTime: disease.diagnosedAt,
        withDate: true,
        withTime: false,
        onChange: (
          DateTime? dateTime,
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
              diagnosedAt: dateTime,
              clearDiagnosedAt: dateTime == null,
            ),
          );
        },
      ),
    );
  }
}
