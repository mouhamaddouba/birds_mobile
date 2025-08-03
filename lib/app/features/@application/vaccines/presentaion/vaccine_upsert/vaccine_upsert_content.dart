import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccine_upsert/providers/vaccine_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_administered_at_view.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_choose_birds_view.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_next_due_date_view.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_notes_field_view.dart';
import 'package:bird_matching_app/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_vaccine_type_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'widgets/views/vaccine_upsert_submit_view.dart';

class VaccineUpsertContent extends ConsumerWidget {
  const VaccineUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      vaccineUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return AppProgressWidget();
    }

    return Column(
      children: [
        // // Field
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Birds
                VaccineUpsertChooseBirdsView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // Vaccine type
                VaccineUpsertVaccineTypeView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // AdministeredAt
                VaccineUpsertAdministeredAtView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // NextDueDate
                VaccineUpsertNextDueDateView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // Notes
                VaccineUpsertNotesFieldView(),
              ],
            ),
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
