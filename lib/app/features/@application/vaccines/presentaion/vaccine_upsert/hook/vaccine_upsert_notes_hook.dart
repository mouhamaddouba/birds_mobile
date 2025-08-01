import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/object_extensions.dart';

import '../providers/vaccine_upsert_controller_provider.dart';

TextEditingController useVaccineUpsertNotes({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _VaccineUpsertNotesHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _VaccineUpsertNotesHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _VaccineUpsertNotesHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _VaccineUpsertNotesHookState();
}

class _VaccineUpsertNotesHookState extends HookState<TextEditingController, _VaccineUpsertNotesHook> {
  late final TextEditingController _vaccineUpsertNotesTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _vaccineUpsertNotesTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _vaccineUpsertNotesTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _vaccineUpsertNotesTextEditingController;
  }

  @override
  void didUpdateHook(_VaccineUpsertNotesHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _vaccineUpsertNotesTextEditingController.removeListener(
      listener,
    );
    _vaccineUpsertNotesTextEditingController.dispose();

    'vaccineUpsertNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    var vaccine = hook.ref
        .read(
          vaccineUpsertControllerProvider,
        )
        .vaccine;

    hook.ref
        .read(
          vaccineUpsertControllerProvider.notifier,
        )
        .updateVaccine(
          value: vaccine.copyWith(
            notes: _vaccineUpsertNotesTextEditingController.text,
          ),
        );
  }
}
