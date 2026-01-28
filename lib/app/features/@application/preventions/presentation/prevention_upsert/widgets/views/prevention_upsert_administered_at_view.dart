import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../global_widgets/app_date_time_pick_widget.dart';
import '../../../../../../../global_widgets/app_label_value_widget.dart';
import '../../providers/prevention_upsert_controller_provider.dart';

class PreventionUpsertAdministeredAtView extends ConsumerWidget {
  const PreventionUpsertAdministeredAtView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    var prevention = ref
        .read(
          preventionUpsertControllerProvider,
        )
        .prevention;

    return AppLabelValueWidget(
      label: context.localization.startDate,
      isRequired: true,
      valueWidget: AppDateTimePickWidget(
        isEnabled: isEditingMode,
        dateTime: prevention.administeredAt,
        withDate: true,
        withTime: false,
        onChange: (
          DateTime? dateTime,
        ) {
          prevention = ref
              .read(
                preventionUpsertControllerProvider,
              )
              .prevention;

          final controller = ref.read(
            preventionUpsertControllerProvider.notifier,
          );
          controller.updatePrevention(
            value: prevention.copyWith(
              administeredAt: dateTime,
              clearAdministeredAt: dateTime == null,
            ),
          );
        },
      ),
    );
  }
}
