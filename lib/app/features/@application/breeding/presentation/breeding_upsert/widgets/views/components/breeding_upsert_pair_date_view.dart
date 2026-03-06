import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/providers/breeding_upsert_controller_provider.dart';

class BreedingUpsertPairDateView extends ConsumerWidget {
  const BreedingUpsertPairDateView({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final matingDate = ref.watch(
      breedingUpsertControllerProvider.select(
        (value) => value.breeding.matingDate,
      ),
    );
    final controller = ref.read(
      breedingUpsertControllerProvider.notifier,
    );
    final localization = context.localization;

    return AppLabelValueWidget(
      label: localization.pairDate,
      valueWidget: AppDateTimePickWidget(
        dateTime: DateTime.tryParse(matingDate ?? ''),
        withTime: false,
        onChange: (date) {
          final current = ref.read(breedingUpsertControllerProvider).breeding;

          if (date == null) {
            controller.updateBreeding(
              current.copyWith(
                clearMatingDate: true,
                clearFirstEggDate: true,
                clearSecondEggDate: true,
                clearFirstEggHatchDate: true,
                clearSecondEggHatchDate: true,
              ),
            );
            return;
          }

          final dateStr = date.toString().split(' ')[0];

          final firstEggDate = date.add(const Duration(days: 8));
          final secondEggDate = firstEggDate.add(const Duration(days: 2));
          final firstHatchDate = firstEggDate.add(const Duration(days: 18));
          final secondHatchDate = firstEggDate.add(const Duration(days: 20));

          controller.updateBreeding(
            current.copyWith(
              matingDate: dateStr,
              firstEggDate: firstEggDate.toString().split(' ')[0],
              secondEggDate: secondEggDate.toString().split(' ')[0],
              firstEggHatchDate: firstHatchDate.toString().split(' ')[0],
              secondEggHatchDate: secondHatchDate.toString().split(' ')[0],
            ),
          );
        },
      ),
    );
  }
}
