import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../hook/prevention_upsert_dosage_hook.dart';
import '../../providers/prevention_upsert_controller_provider.dart';

class PreventionUpsertDosageFieldView extends HookConsumerWidget {
  const PreventionUpsertDosageFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final prevention = ref.watch(
      preventionUpsertControllerProvider.select(
        (value) => value.prevention,
      ),
    );

    final dosage = prevention.dosage;

    final dosageTextEditingController = usePreventionUpsertDosage(
      initialText: dosage ?? '',
      ref: ref,
    );

    useEffect(
      () {
        if (dosageTextEditingController.text != dosage) {
          dosageTextEditingController.text = dosage ?? '';
        }

        return () {};
      },
    );

    return AppLabelValueWidget(
      label: context.localization.dosage,
      valueWidget: AppTextFieldWidget(
        isEnabled: isEditingMode,
        textAlign: TextAlign.start,
        enableSuggestions: false,
        autocorrect: false,
        textController: dosageTextEditingController,
        text: dosage ?? '',
        hintText: ' ',
        maxLines: 2,
        minLines: 2,
        textInputAction: TextInputAction.done,
      ),
    );
  }
}
