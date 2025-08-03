import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases_upsert/providers/diseases_upsert_controller_provider.dart';
import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_diagnosed_at_view.dart';
import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_next_checkup_at_view.dart';
import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_notes_field_view.dart';
import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_symptoms_field_view.dart';
import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_treatment_field_view.dart';
import 'package:bird_matching_app/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_vaccine_type_view.dart';
import 'package:bird_matching_app/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/widget_extensions.dart';
import 'package:bird_matching_app/app/core/values/app_dimensions.dart';
import 'widgets/views/diseases_upsert_choose_birds_view.dart';
import 'widgets/views/diseases_upsert_submit_view.dart';

class DiseaseUpsertContent extends ConsumerWidget {
  const DiseaseUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      diseaseUpsertControllerProvider.select(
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
                DiseaseUpsertChooseBirdsView(),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Disease
                DiseaseUpsertDiseaseTypeView(),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Diagnosed at
                DiseasesUpsertDiagnosedAtView(),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Symptoms
                DiseaseUpsertSymptomsFieldView(),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Treatment
                DiseaseUpsertTreatmentFieldView(),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Next checkup at
                DiseasesUpsertNextCheckupAtView(),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Notes
                DiseaseUpsertNotesFieldView(),
              ],
            ),
          ),
        ),

        // Submit
        DiseaseUpsertSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
