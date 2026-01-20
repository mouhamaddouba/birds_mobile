import 'package:birds_mobile/app/features/@application/preventions/presentation/prevention_upsert/widgets/views/prevention_upsert_administered_at_view.dart';
import 'package:birds_mobile/app/features/@application/preventions/presentation/prevention_upsert/widgets/views/prevention_upsert_dosage_field_view.dart';
import 'package:birds_mobile/app/features/@application/preventions/presentation/prevention_upsert/widgets/views/prevention_upsert_frequency_view.dart';
import 'package:birds_mobile/app/features/@application/preventions/presentation/prevention_upsert/widgets/views/prevention_upsert_end_date_view.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
import 'providers/prevention_upsert_controller_provider.dart';
import 'widgets/views/prevention_upsert_choose_birds_view.dart';
import 'widgets/views/prevention_upsert_next_due_date_view.dart';
import 'widgets/views/prevention_upsert_notes_field_view.dart';
import 'widgets/views/prevention_upsert_prevention_type_view.dart';
import 'widgets/views/prevention_upsert_submit_view.dart';

class PreventionUpsertContent extends ConsumerWidget {
  const PreventionUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return AppProgressWidget();
    }

    return Column(
      children: [
        // Fields section
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Birds selection
                const PreventionUpsertChooseBirdsView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Prevention type selection
                const PreventionUpsertPreventionTypeView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Dosage input
                const PreventionUpsertDosageFieldView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Frequency selection
                const PreventionUpsertFrequencyView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Administered date selection
                const PreventionUpsertAdministeredAtView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Next due date selection
                const PreventionUpsertNextDueDateView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // End date selection
                const PreventionUpsertEndDateView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Additional notes
                const PreventionUpsertNotesFieldView(),
              ],
            ),
          ),
        ),

        // Submit button
        const PreventionUpsertSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
