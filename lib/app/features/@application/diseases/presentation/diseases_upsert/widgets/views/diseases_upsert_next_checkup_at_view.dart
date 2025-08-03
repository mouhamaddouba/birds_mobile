import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../global_widgets/app_date_time_pick_widget.dart';
import '../../../../../../../global_widgets/app_label_value_widget.dart';
import '../../providers/diseases_upsert_controller_provider.dart';

class DiseasesUpsertNextCheckupAtView extends ConsumerWidget {
  const DiseasesUpsertNextCheckupAtView({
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
      label: context.localization.nextCheckupAt,
      valueWidget: AppDateTimePickWidget(
        isEnabled: isEditingMode,
        dateTime: disease.nextCheckupAt,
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
              nextCheckupAt: dateTime,
              clearCheckupAt: dateTime == null,
            ),
          );
        },
      ),
    );
  }
}
