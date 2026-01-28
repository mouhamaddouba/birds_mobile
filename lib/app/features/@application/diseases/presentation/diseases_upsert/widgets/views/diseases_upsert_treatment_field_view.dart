import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:birds_mobile/app/core/extensions/context_extensions.dart';
import 'package:birds_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:birds_mobile/app/global_widgets/app_text_field_widget.dart';

import '../../hook/diseases_upsert_treatment_hook.dart';
import '../../providers/diseases_upsert_controller_provider.dart';

class DiseaseUpsertTreatmentFieldView extends HookConsumerWidget {
  const DiseaseUpsertTreatmentFieldView({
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

    final disease = ref
        .read(
          diseaseUpsertControllerProvider,
        )
        .disease;

    final treatment = disease.treatment;

    final treatmentTextEditingController = useDiseaseUpsertTreatment(
      initialText: treatment ?? '',
      ref: ref,
    );

    return AppLabelValueWidget(
      label: context.localization.treatment,
      isRequired: true,
      valueWidget: AppTextFieldWidget(
        isEnabled: isEditingMode,
        textAlign: TextAlign.start,
        enableSuggestions: false,
        autocorrect: false,
        textController: treatmentTextEditingController,
        text: treatment ?? '',
        hintText: ' ',
        maxLines: 3,
        minLines: 3,
        textInputAction: TextInputAction.done,
      ),
    );
  }
}
