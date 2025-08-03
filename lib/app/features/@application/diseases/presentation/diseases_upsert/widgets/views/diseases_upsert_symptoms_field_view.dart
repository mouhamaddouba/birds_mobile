import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../hook/diseases_upsert_symptoms_hook.dart';
import '../../providers/diseases_upsert_controller_provider.dart';

class DiseaseUpsertSymptomsFieldView extends HookConsumerWidget {
  const DiseaseUpsertSymptomsFieldView({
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

    final symptoms = disease.symptoms;

    final symptomsTextEditingController = useDiseaseUpsertSymptoms(
      initialText: symptoms ?? '',
      ref: ref,
    );

    return AppLabelValueWidget(
      label: context.localization.symptoms,
      valueWidget: AppTextFieldWidget(
        isEnabled: isEditingMode,
        textAlign: TextAlign.start,
        enableSuggestions: false,
        autocorrect: false,
        textController: symptomsTextEditingController,
        text: symptoms ?? '',
        hintText: ' ',
        maxLines: 3,
        minLines: 3,
        textInputAction: TextInputAction.done,
      ),
    );
  }
}
