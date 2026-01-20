import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/features/@application/diseases/presentation/diseases_upsert/providers/diseases_upsert_controller_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class DiseaseUpsertDosageFieldView extends ConsumerWidget {
  const DiseaseUpsertDosageFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final disease = ref.watch(
      diseaseUpsertControllerProvider.select(
        (value) => value.disease,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.dosage,
      valueWidget: AppTextFieldWidget(
        isEnabled: isEditingMode,
        text: disease.dosage ?? '',
        hintText: context.localization.typeHere,
        onChanged: (
          String value,
        ) {
          final controller = ref.read(
            diseaseUpsertControllerProvider.notifier,
          );
          controller.updateDosage(
            value: value,
          );
        },
      ),
    );
  }
}
