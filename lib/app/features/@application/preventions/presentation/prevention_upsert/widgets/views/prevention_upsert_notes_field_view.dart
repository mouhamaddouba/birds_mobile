import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/context_extensions.dart';
import 'package:bird_matching_app/app/global_widgets/app_label_value_widget.dart';
import 'package:bird_matching_app/app/global_widgets/app_text_field_widget.dart';

import '../../hook/prevention_upsert_notes_hook.dart';
import '../../providers/prevention_upsert_controller_provider.dart';

class PreventionUpsertNotesFieldView extends HookConsumerWidget {
  const PreventionUpsertNotesFieldView({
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

    final notes = prevention.notes;

    final notesTextEditingController = usePreventionUpsertNotes(
      initialText: notes ?? '',
      ref: ref,
    );

    useEffect(
      () {
        if (notesTextEditingController.text != notes) {
          notesTextEditingController.text = notes ?? '';
        }

        return () {};
      },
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
