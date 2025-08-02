import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../hook/vaccine_upsert_notes_hook.dart';
import '../../providers/vaccine_upsert_controller_provider.dart';

class VaccineUpsertNotesFieldView extends HookConsumerWidget {
  const VaccineUpsertNotesFieldView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditingMode = ref.watch(
      vaccineUpsertControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    final vaccine = ref
        .read(
          vaccineUpsertControllerProvider,
        )
        .vaccine;

    final notes = vaccine.notes;

    final notesTextEditingController = useVaccineUpsertNotes(
      initialText: notes ?? '',
      ref: ref,
    );


    return AppLabelValueWidget(
      label: context.localization.notes,
      valueWidget: AppTextFieldWidget(
        isEnabled: isEditingMode,
        textAlign: TextAlign.start,
        enableSuggestions: false,
        autocorrect: false,
        textController: notesTextEditingController,
        text: notes ?? '',
        hintText: ' ',
        maxLines: 3,
        minLines: 3,
        textInputAction: TextInputAction.done,
      ),
    );
  }
}
