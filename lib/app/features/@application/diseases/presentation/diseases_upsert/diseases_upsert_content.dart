import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/providers/diseases_upsert_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/disease_upsert_diagnosed_at_view.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/disease_upsert_next_checkup_at_view.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/disease_upsert_notes_field_view.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_symptoms_field_view.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_treatment_field_view.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/diseases_upsert_disease_type_view.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/disease_upsert_dosage_field_view.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/disease_upsert_frequency_view.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/widgets/views/disease_upsert_end_date_view.dart';
import 'package:birds_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/widget_extensions.dart';
import 'package:birds_mobile/app/core/values/app_dimensions.dart';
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
        // Form Fields Section
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Birds selection view
                const DiseaseUpsertChooseBirdsView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Disease type selection view
                const DiseaseUpsertDiseaseTypeView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Diagnosed date view
                const DiseasesUpsertDiagnosedAtView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Symptoms field view
                const DiseaseUpsertSymptomsFieldView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Treatment field view
                const DiseaseUpsertTreatmentFieldView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Dosage field view
                const DiseaseUpsertDosageFieldView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Frequency selection view
                const DiseaseUpsertFrequencyView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Next checkup date view
                const DiseasesUpsertNextCheckupAtView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // End date selection view
                const DiseaseUpsertEndDateView(),

                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Notes field view
                const DiseaseUpsertNotesFieldView(),
              ],
            ),
          ),
        ),

        // Submit action view
        const DiseaseUpsertSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
