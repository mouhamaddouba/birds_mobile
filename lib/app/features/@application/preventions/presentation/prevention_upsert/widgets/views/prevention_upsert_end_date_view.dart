import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/preventions/presentation/prevention_upsert/providers/prevention_upsert_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../../global_widgets/app_date_time_pick_widget.dart';
import '../../../../../../../global_widgets/app_label_value_widget.dart';

class PreventionUpsertEndDateView extends ConsumerWidget {
  const PreventionUpsertEndDateView({
    super.key,
  });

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

    final prevention = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.prevention,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.endDate,
      valueWidget: AppDateTimePickWidget(
        isEnabled: isEditingMode,
        dateTime: prevention.endDate,
        withDate: true,
        withTime: false,
        onChange: (
          DateTime? dateTime,
        ) {
          final controller = ref.read(
            preventionUpsertControllerProvider.notifier,
          );
          controller.updateEndDate(
            value: dateTime,
          );
        },
      ),
    );
  }
}
