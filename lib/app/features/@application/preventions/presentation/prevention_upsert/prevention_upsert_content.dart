import 'package:bird_matching_app/app/features/@application/preventions/presentation/prevention_upsert/widgets/views/prevention_upsert_administered_at_view.dart';
import 'package:bird_matching_app/app/features/@application/preventions/presentation/prevention_upsert/widgets/views/prevention_upsert_dosage_field_view.dart';
import 'package:bird_matching_app/app/features/@application/preventions/presentation/prevention_upsert/widgets/views/prevention_upsert_vaccine_type_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'providers/prevention_upsert_controller_provider.dart';
import 'widgets/views/prevention_upsert_choose_birds_view.dart';
import 'widgets/views/prevention_upsert_next_due_date_view.dart';
import 'widgets/views/prevention_upsert_notes_field_view.dart';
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
        // // Field
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Birds
                PreventionUpsertChooseBirdsView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // Prevention type
                PreventionUpsertPreventionTypeView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // Dosage
                PreventionUpsertDosageFieldView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // AdministeredAt
                PreventionUpsertAdministeredAtView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // NextDueDate
                PreventionUpsertNextDueDateView(),
            
                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),
            
                // Notes
                PreventionUpsertNotesFieldView(),
              ],
            ),
          ),
        ),

        // Submit
        PreventionUpsertSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
