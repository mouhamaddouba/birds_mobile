import 'package:bird_matching_app/app/features/@application/birds/birds_sheet/widgets/choose_birds_widget.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccine_upsert/providers/vaccine_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccines/providers/vaccines_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'widgets/views/vaccine_upsert_submit_view.dart';
import 'widgets/views/vaccineupsert_name_level_field_view.dart';

class VaccineUpsertContent extends ConsumerWidget {
  const VaccineUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        // // Field
        Expanded(
          child: Column(
            children: [
              ChooseBirdsWidget(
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
              VaccineUpsertNameVaccineFieldView(),
            ],
          ),
        ),

        // Submit
        VaccineUpsertSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
