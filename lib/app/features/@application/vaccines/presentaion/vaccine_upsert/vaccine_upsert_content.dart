import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/providers/vaccine_upsert_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_administered_at_view.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_choose_birds_view.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_next_due_date_view.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_notes_field_view.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_vaccine_type_view.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_frequency_view.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccine_upsert/widgets/views/vaccine_upsert_end_date_view.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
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
        // Form Fields Section
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Birds selection view
                const VaccineUpsertChooseBirdsView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Vaccine type selection view
                const VaccineUpsertVaccineTypeView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Administered date view
                const VaccineUpsertAdministeredAtView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Next due date view
                const VaccineUpsertNextDueDateView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Frequency selection view
                const VaccineUpsertFrequencyView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // End date selection view
                const VaccineUpsertEndDateView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Notes field view
                const VaccineUpsertNotesFieldView(),
              ],
            ),
          ),
        ),

        // Submit action view
        const VaccineUpsertSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
